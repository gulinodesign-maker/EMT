import Foundation
import CoreBluetooth
import Combine

struct NearbyPeripheral: Identifiable, Equatable {
    let id: UUID
    let name: String
    let rssi: Int
}

@MainActor
final class JKBluetoothManager: NSObject, ObservableObject, @preconcurrency CBCentralManagerDelegate, @preconcurrency CBPeripheralDelegate {
    @Published private(set) var state = "Bluetooth in inizializzazione"
    @Published private(set) var isScanning = false
    @Published private(set) var isConnected = false
    @Published private(set) var nearby: [NearbyPeripheral] = []
    @Published private(set) var snapshot: JKSnapshot?
    @Published private(set) var deviceInfo: JKDeviceInfo?
    @Published private(set) var frameCount = 0
    @Published private(set) var rawCount = 0
    @Published private(set) var lastError: String?
    @Published var format: JKFrameFormat = .automatic
    @Published var cellCount: Int = 20
    let session = RideSession()

    private var central: CBCentralManager!
    private var peripherals: [UUID: CBPeripheral] = [:]
    private var connected: CBPeripheral?
    private var writeCharacteristic: CBCharacteristic?
    private var notifyCharacteristic: CBCharacteristic?
    private var assembler = JKFrameAssembler()
    private var counter: UInt8 = 0

    override init() {
        super.init()
        if let saved = UserDefaults.standard.string(forKey: "ecojumbo.frameFormat"),
           let parsed = JKFrameFormat(rawValue: saved) {
            format = parsed
        }
        let savedCount = UserDefaults.standard.integer(forKey: "ecojumbo.cellCount")
        if (1...24).contains(savedCount) { cellCount = savedCount }
        central = CBCentralManager(delegate: self, queue: .main)
    }

    func scan() {
        guard central.state == .poweredOn else { state = "Attiva Bluetooth e autorizza Ecojumbo"; return }
        nearby = []
        peripherals = [:]
        isScanning = true
        state = "Ricerca BMS Bluetooth…"
        central.scanForPeripherals(withServices: nil, options: [CBCentralManagerScanOptionAllowDuplicatesKey: false])
    }

    func stopScan() {
        central.stopScan()
        isScanning = false
        if !isConnected { state = "Ricerca terminata" }
    }

    func connect(_ device: NearbyPeripheral) {
        guard let peripheral = peripherals[device.id] else { return }
        stopScan()
        if let old = connected { central.cancelPeripheralConnection(old) }
        resetConnection()
        connected = peripheral
        peripheral.delegate = self
        state = "Connessione a \(device.name)…"
        central.connect(peripheral, options: nil)
    }

    func disconnect() {
        if let device = connected { central.cancelPeripheralConnection(device) }
        resetConnection()
        state = "Disconnesso"
    }

    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        switch central.state {
        case .poweredOn: state = "Bluetooth pronto"
        case .poweredOff: resetConnection(); state = "Bluetooth spento"
        case .unauthorized: resetConnection(); state = "Permesso Bluetooth negato"
        case .unsupported: resetConnection(); state = "Bluetooth LE non supportato"
        default: state = "Bluetooth non disponibile"
        }
    }

    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral,
                        advertisementData: [String: Any], rssi RSSI: NSNumber) {
        let name = (advertisementData[CBAdvertisementDataLocalNameKey] as? String)
            ?? peripheral.name ?? "Dispositivo senza nome"
        peripherals[peripheral.identifier] = peripheral
        let record = NearbyPeripheral(id: peripheral.identifier, name: name, rssi: RSSI.intValue)
        if let index = nearby.firstIndex(where: { $0.id == record.id }) { nearby[index] = record }
        else { nearby.append(record) }
        nearby.sort { left, right in
            let leftJK = left.name.uppercased().contains("JK") || left.name.uppercased().contains("BMS")
            let rightJK = right.name.uppercased().contains("JK") || right.name.uppercased().contains("BMS")
            if leftJK != rightJK { return leftJK }
            return left.rssi > right.rssi
        }
    }

    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        isConnected = true
        state = "Connesso via Bluetooth · ricerca servizio JK"
        peripheral.discoverServices([CBUUID(string: "FFE0")])
    }

    func centralManager(_ central: CBCentralManager, didFailToConnect peripheral: CBPeripheral, error: Error?) {
        resetConnection()
        lastError = error?.localizedDescription ?? "Collegamento non riuscito"
        state = "Connessione fallita"
    }

    func centralManager(_ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?) {
        resetConnection()
        state = "BMS scollegato"
        if let error { lastError = error.localizedDescription }
    }

    func peripheral(_ peripheral: CBPeripheral, didDiscoverServices error: Error?) {
        if let error { lastError = error.localizedDescription; return }
        guard let services = peripheral.services else { return }
        for service in services where service.uuid == CBUUID(string: "FFE0") {
            peripheral.discoverCharacteristics([CBUUID(string: "FFE1")], for: service)
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didDiscoverCharacteristicsFor service: CBService, error: Error?) {
        if let error { lastError = error.localizedDescription; return }
        for characteristic in service.characteristics ?? [] where characteristic.uuid == CBUUID(string: "FFE1") {
            if characteristic.properties.contains(.notify) || characteristic.properties.contains(.indicate) {
                notifyCharacteristic = characteristic
                peripheral.setNotifyValue(true, for: characteristic)
            }
            if characteristic.properties.contains(.writeWithoutResponse) || characteristic.properties.contains(.write) {
                writeCharacteristic = characteristic
            }
        }
        if notifyCharacteristic == nil || writeCharacteristic == nil {
            state = "Connesso, ma servizio JK non compatibile"
            lastError = "Servizio FFE0 / caratteristiche FFE1 non trovati o non compatibili."
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didUpdateNotificationStateFor characteristic: CBCharacteristic, error: Error?) {
        if let error { lastError = error.localizedDescription; return }
        guard characteristic.isNotifying else { return }
        state = "In ascolto: richieste di sola lettura"
        // These are ONLY documented read requests: no protection settings are altered.
        sendRead(0x96)
        sendRead(0x97)
    }

    func peripheral(_ peripheral: CBPeripheral, didUpdateValueFor characteristic: CBCharacteristic, error: Error?) {
        if let error { lastError = error.localizedDescription; return }
        guard let value = characteristic.value else { return }
        rawCount += 1
        for frame in assembler.append(value) {
            frameCount += 1
            switch frame[4] {
            case 0x02:
                if let live = JKProtocol.decode(frame, format: format, cellCount: cellCount) {
                    snapshot = live
                    session.add(live)
                    lastError = nil
                    state = "BMS JK · dati verificati"
                } else {
                    state = "Frame ricevuti: formato da verificare"
                    lastError = "Frame JK valido, ma i dati non corrispondono al formato selezionato. Prova JK02 24S o 32S; non viene mostrato alcun valore incerto."
                }
            case 0x03:
                deviceInfo = JKProtocol.deviceInfo(frame)
            default: break
            }
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didWriteValueFor characteristic: CBCharacteristic, error: Error?) {
        if let error { lastError = error.localizedDescription }
    }

    func requestRead() {
        guard isConnected else { return }
        sendRead(0x96)
        sendRead(0x97)
    }

    private func sendRead(_ opcode: UInt8) {
        guard let connected, let characteristic = writeCharacteristic else { return }
        counter &+= 1
        let payload = JKProtocol.request(opcode, counter: counter)
        let writeType: CBCharacteristicWriteType = characteristic.properties.contains(.writeWithoutResponse) ? .withoutResponse : .withResponse
        connected.writeValue(payload, for: characteristic, type: writeType)
    }

    func applyFormat(_ next: JKFrameFormat, cells: Int) {
        format = next
        cellCount = max(1, min(cells, 24))
        snapshot = nil
        session.pause()
        assembler.reset()
        if isConnected { state = "Formato aggiornato: attendi una lettura reale" }
    }

    private func resetConnection() {
        isConnected = false
        snapshot = nil
        deviceInfo = nil
        writeCharacteristic = nil
        notifyCharacteristic = nil
        connected = nil
        assembler.reset()
        session.pause()
    }
}


// EMT 143: telemetry only, with the single documented session authentication
// used on this exact Ecojumbo in SEVCON Manager. No configuration downloads,
// NMT commands, persistence commands or arbitrary CAN transmit interface.
@MainActor
final class EMTSevconReader: NSObject, ObservableObject, @preconcurrency CBCentralManagerDelegate, @preconcurrency CBPeripheralDelegate {
    @Published private(set) var status = "CAN scollegato"
    @Published private(set) var rpm: Double?
    @Published private(set) var voltage: Double?
    @Published private(set) var current: Double?
    @Published private(set) var consumedKWh = 0.0
    @Published private(set) var recoveredKWh = 0.0
    @Published private(set) var peakDraw = 0.0
    @Published private(set) var peakRegen = 0.0
    @Published private(set) var active = false
    @Published private(set) var bluetoothConnected = false
    @Published private(set) var canIdentified = false
    @Published private(set) var accessLevel: Int?
    @Published private(set) var telemetryActive = false
    @Published private(set) var authenticationStatus = "Non verificata"
    private static let service = CBUUID(string: "4FAFC201-1FB5-459E-8FCC-C5C9C331914B")
    private static let rx = CBUUID(string: "BEB5484A-36E1-4688-B7F5-EA07361B26A8")
    private static let tx = CBUUID(string: "BEB5483E-36E1-4688-B7F5-EA07361B26A8")
    private var central: CBCentralManager?
    private var peer: CBPeripheral?
    private var writer: CBCharacteristic?
    private var timer: Task<Void, Never>?
    private var retry: Task<Void, Never>?
    private var ready = false
    private var statusAck = false
    private var controllerWanted = false
    private var terminal = false
    private var attemptAt = Date()
    private var identity = 0
    private let expected: [UInt32] = [0x1E, 0x07055012, 0x00010012, 1106200293]
    private var firmware = [UInt8]()
    private var firmwarePhase = 0
    private var loginPhase = 0
    private var loginAttempted = false
    private var stage = 0
    private enum RequestKind: Equatable { case upload, firmwareSegment, userID, login }
    private var pending: (index: UInt16, sub: UInt8, kind: RequestKind, start: Date, packet: [UInt8])?
    private var answered = false
    private var rpmAt: Date?
    private var voltageAt: Date?
    private var currentAt: Date?
    private var lastPower: (Date, Double)?
    private var pollIndex = 0
    private let telemetryKeys: [(UInt16, UInt8)] = [(0x5100,2),(0x5100,1),(0x5100,2),(0x606C,0)]

    var watts: Double? {
        guard let voltage, let current, let v = voltageAt, let c = currentAt,
              abs(v.timeIntervalSince(c)) <= 1.5 else { return nil }
        return voltage * current
    }
    func speed(circumference: Double) -> Double? {
        guard circumference.isFinite, (0.5...3.5).contains(circumference) else { return nil }
        return rpm.map { abs($0) * circumference * 0.06 }
    }
    func resetTrip() {
        consumedKWh = 0; recoveredKWh = 0; peakDraw = 0; peakRegen = 0; lastPower = nil
    }
    func start(autoConnect: Bool = true) {
        stop()
        active = true
        controllerWanted = autoConnect
        beginConnection()
    }
    func connectController() {
        if !active { start(); return }
        if terminal || !bluetoothConnected {
            start(); return
        }
        controllerWanted = true
        if !ready { status = "Attendo firmware Waveshare" }
    }
    private func clearLive() {
        rpm = nil; voltage = nil; current = nil; lastPower = nil
        rpmAt = nil; voltageAt = nil; currentAt = nil; telemetryActive = false
    }
    private func clearLink() {
        timer?.cancel(); timer = nil
        central?.stopScan()
        if let peer {
            if let writer, stage != 0, peer.state == .connected {
                peer.writeValue(Data([0x0A, 0x11, 0]), for: writer, type: .withResponse)
            }
            central?.cancelPeripheralConnection(peer)
        }
        // New central object for every attempt; ignore callbacks from old sessions.
        central = nil; peer = nil; writer = nil
        ready = false; statusAck = false; bluetoothConnected = false
        identity = 0; canIdentified = false; accessLevel = nil
        firmware = []; firmwarePhase = 0; loginPhase = 0; loginAttempted = false
        pending = nil; stage = 0; answered = false; pollIndex = 0
        authenticationStatus = "Non verificata"
        clearLive()
    }
    func stop() {
        active = false; controllerWanted = false; terminal = false
        retry?.cancel(); retry = nil
        clearLink()
        status = "CAN scollegato"
    }
    private func beginConnection() {
        guard active else { return }
        clearLink()
        terminal = false; attemptAt = Date()
        status = "Ricerca Waveshare"
        central = CBCentralManager(delegate: self, queue: .main)
        timer = Task { [weak self] in
            while !Task.isCancelled {
                guard let self, self.active else { return }
                self.tick()
                do { try await Task.sleep(for: .milliseconds(100)) } catch { return }
            }
        }
    }
    private func fail(_ message: String, reconnect: Bool = false) {
        // Never repeat an ambiguous login automatically.
        let uncertainLogin = pending?.kind == .userID || pending?.kind == .login ||
            (loginAttempted && loginPhase < 4)
        clearLink()
        status = message
        terminal = !reconnect || uncertainLogin
        if terminal { authenticationStatus = "Verifica interrotta · riprova manualmente" }
        retry?.cancel(); retry = nil
        guard active, !terminal else { return }
        status += " · riconnessione automatica"
        retry = Task { [weak self] in
            do { try await Task.sleep(for: .seconds(4)) } catch { return }
            guard let self, self.active, !self.terminal else { return }
            self.beginConnection()
        }
    }
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        guard active, self.central === central else { return }
        if central.state == .poweredOn {
            central.scanForPeripherals(withServices: [Self.service], options: nil)
        } else if central.state == .unauthorized || central.state == .unsupported {
            fail("Bluetooth non autorizzato o incompatibile")
        } else if central.state == .poweredOff {
            fail("Bluetooth spento", reconnect: true)
        }
    }
    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String: Any], rssi RSSI: NSNumber) {
        guard active, self.central === central, peer == nil else { return }
        central.stopScan(); peer = peripheral; peripheral.delegate = self
        status = "Waveshare trovata · collegamento"
        central.connect(peripheral, options: nil)
    }
    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        guard active, self.central === central, peer === peripheral else { return }
        bluetoothConnected = true; status = "Bluetooth connesso · ricerca servizi"
        peripheral.discoverServices([Self.service])
    }
    func centralManager(_ central: CBCentralManager, didFailToConnect peripheral: CBPeripheral, error: Error?) {
        guard active, self.central === central, peer === peripheral else { return }
        fail("Connessione Bluetooth non riuscita", reconnect: true)
    }
    func centralManager(_ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?) {
        guard active, self.central === central, peer === peripheral else { return }
        fail("Waveshare scollegata", reconnect: true)
    }
    func peripheral(_ peripheral: CBPeripheral, didDiscoverServices error: Error?) {
        guard active, peer === peripheral else { return }
        guard error == nil, let service = peripheral.services?.first(where: { $0.uuid == Self.service }) else { fail("Servizio CAN assente"); return }
        peripheral.discoverCharacteristics([Self.rx, Self.tx], for: service)
    }
    func peripheral(_ peripheral: CBPeripheral, didDiscoverCharacteristicsFor service: CBService, error: Error?) {
        guard active, peer === peripheral else { return }
        guard error == nil, let rx = service.characteristics?.first(where: { $0.uuid == Self.rx && $0.properties.contains(.notify) }),
              let tx = service.characteristics?.first(where: { $0.uuid == Self.tx && $0.properties.contains(.write) }) else { fail("Firmware BLE incompatibile"); return }
        writer = tx; peripheral.setNotifyValue(true, for: rx)
    }
    func peripheral(_ peripheral: CBPeripheral, didUpdateNotificationStateFor characteristic: CBCharacteristic, error: Error?) {
        guard active, peer === peripheral, characteristic.uuid == Self.rx else { return }
        guard error == nil, characteristic.isNotifying else { fail("Notifiche CAN non disponibili"); return }
        status = "Verifica firmware Waveshare"
        // Independent acknowledgement: do not mistake status ACK for ARM ACK.
        stage = 4; statusAck = false; send([0x0A, 0x12])
    }
    private func send(_ bytes: [UInt8]) {
        if let peer, let writer { peer.writeValue(Data(bytes), for: writer, type: .withResponse) }
    }
    private func tick() {
        let now = Date()
        if let t = rpmAt, now.timeIntervalSince(t) > 3 { rpm = nil; rpmAt = nil }
        if let t = voltageAt, now.timeIntervalSince(t) > 3 { voltage = nil; voltageAt = nil; lastPower = nil }
        if let t = currentAt, now.timeIntervalSince(t) > 3 { current = nil; currentAt = nil; lastPower = nil }
        telemetryActive = rpm != nil && voltage != nil && current != nil
        guard ready, statusAck else {
            if now.timeIntervalSince(attemptAt) > 15 { fail("Attesa Waveshare / firmware 1 Mbps", reconnect: true) }
            return
        }
        guard controllerWanted else { return }
        if let p = pending {
            if now.timeIntervalSince(p.start) > 5 {
                fail(String(format: "Timeout SDO %04X:%02X", Int(p.index), Int(p.sub)), reconnect: true)
            }
            return
        }
        guard stage == 0 else { return }
        if identity < expected.count {
            status = "Identificazione Sevcon \(identity + 1)/4"
            request(0x1018, UInt8(identity + 1)); return
        }
        if firmwarePhase == 0 { status = "Verifica firmware Sevcon"; request(0x100A, 0); return }
        if firmwarePhase == 1 || firmwarePhase == 2 {
            request(0x100A, 0, kind: .firmwareSegment); return
        }
        if loginPhase == 0 {
            status = "Verifica livello di accesso"
            request(0x5000, 1); return
        }
        if loginPhase == 1 {
            loginAttempted = true; authenticationStatus = "Autenticazione in corso"
            request(0x5000, 3, kind: .userID); return
        }
        if loginPhase == 2 { request(0x5000, 2, kind: .login); return }
        if loginPhase == 3 && loginAttempted && accessLevel != 4 {
            status = "Verifica esito autenticazione"
            request(0x5000, 1); return
        }
        guard accessLevel == 4, firmwarePhase == 3 else { return }
        let key = telemetryKeys[pollIndex]
        pollIndex = (pollIndex + 1) % telemetryKeys.count
        request(key.0, key.1)
    }
    private func request(_ index: UInt16, _ sub: UInt8, kind: RequestKind = .upload) {
        guard stage == 0, pending == nil, controllerWanted, ready, statusAck else { return }
        let verified = identity == expected.count
        let firmwareOK = firmwarePhase == 3 && firmware == Array("UK0319A44".utf8) + [0]
        let payload: [UInt8]
        switch kind {
        case .upload:
            guard (index == 0x1018 && identity < expected.count && sub == UInt8(identity + 1)) ||
                (verified && index == 0x100A && sub == 0 && firmwarePhase == 0) ||
                (verified && firmwareOK && index == 0x5000 && sub == 1 && (loginPhase == 0 || loginPhase == 3)) ||
                (verified && firmwareOK && accessLevel == 4 &&
                    ((index == 0x606C && sub == 0) || (index == 0x5100 && (1...2).contains(sub)))) else { return }
            payload = [0x40, UInt8(index & 255), UInt8(index >> 8), sub, 0, 0, 0, 0]
        case .firmwareSegment:
            guard verified, index == 0x100A, sub == 0, firmwarePhase == 1 || firmwarePhase == 2 else { return }
            payload = [firmwarePhase == 1 ? 0x60 : 0x70, 0, 0, 0, 0, 0, 0, 0]
        case .userID:
            // Fixed session-only authentication from the public OVMS/Twizy procedure,
            // previously exercised on this unit. No generic SDO download API.
            guard verified, firmwareOK, loginAttempted, accessLevel == 0, loginPhase == 1, index == 0x5000, sub == 3 else { return }
            payload = [0x2B, 0, 0x50, 3, 0, 0, 0, 0]
        case .login:
            guard verified, firmwareOK, loginAttempted, accessLevel == 0, loginPhase == 2, index == 0x5000, sub == 2 else { return }
            payload = [0x2B, 0, 0x50, 2, 0xDF, 0x4B, 0, 0]
        }
        pending = (index, sub, kind, Date(), [0x0A, 0x0C, 0, 0, 0x06, 0x01, 0] + payload)
        answered = false; stage = 1; send([0x0A, 0x11, 1])
    }
    func peripheral(_ peripheral: CBPeripheral, didWriteValueFor characteristic: CBCharacteristic, error: Error?) {
        guard active, peer === peripheral, characteristic.uuid == Self.tx else { return }
        if error != nil { fail("Errore BLE · richiesta sospesa", reconnect: true); return }
        if stage == 4 { statusAck = true; stage = 0; return }
        guard let p = pending else { return }
        switch stage {
        case 1: stage = 2; send(p.packet)
        case 2: stage = 3; send([0x0A, 0x11, 0])
        case 3: stage = 0; if answered { pending = nil }
        default: break
        }
    }
    private func complete() {
        answered = true
        if stage == 0 { pending = nil }
    }
    func peripheral(_ peripheral: CBPeripheral, didUpdateValueFor characteristic: CBCharacteristic, error: Error?) {
        guard active, peer === peripheral, characteristic.uuid == Self.rx, error == nil,
              let data = characteristic.value else { return }
        if let info = String(data: data, encoding: .utf8) {
            if info.contains("SEVCON BLE CAN 1M RX TX READY") || info.contains("SEVCON 1M RX TX READY") {
                if !ready {
                    ready = true
                    status = controllerWanted ? "Bridge 1 Mbps · identificazione CAN" : "Bluetooth pronto · connetti centralina"
                }
                return
            }
        }
        guard ready, let p = pending, !answered, stage != 1 else { return }
        let b = [UInt8](data)
        guard b.count == 16, b[0] == 0x0A, b[1] == 0x0E,
              b[2] == 0, b[3] == 0, b[4] == 5, b[5] == 0x81, b[6] == 0, b[7] == 8 else { return }
        let matching = b[9] == UInt8(p.index & 255) && b[10] == UInt8(p.index >> 8) && b[11] == p.sub
        let raw = UInt32(b[12]) | (UInt32(b[13]) << 8) | (UInt32(b[14]) << 16) | (UInt32(b[15]) << 24)
        if b[8] == 0x80 && matching {
            fail(String(format: "SDO %04X:%02X rifiutato (%08X)", Int(p.index), Int(p.sub), raw)); return
        }
        if p.kind == .firmwareSegment {
            if firmwarePhase == 1 && b[8] == 0 {
                firmware += Array(b[9...15]); firmwarePhase = 2
            } else if firmwarePhase == 2 && b[8] == 0x19 {
                firmware += Array(b[9...11])
                guard firmware == Array("UK0319A44".utf8) + [0] else { fail("Firmware Sevcon non corrispondente"); return }
                firmwarePhase = 3
            } else { return }
            complete(); return
        }
        guard matching else { return }
        if p.kind == .userID || p.kind == .login {
            guard b[8] == 0x60 else { fail("Conferma login inattesa"); return }
            loginPhase += 1
            complete(); return
        }
        let now = Date()
        if p.index == 0x1018 {
            guard b[8] == 0x43, identity < expected.count, raw == expected[identity] else { fail("Identità Sevcon non corrispondente"); return }
            identity += 1
            if identity == expected.count { canIdentified = true }
        } else if p.index == 0x100A {
            guard b[8] == 0x41, raw == 10 else { fail("Formato firmware Sevcon inatteso"); return }
            firmwarePhase = 1
        } else if p.index == 0x5000 {
            guard b[8] == 0x4F else { fail("Formato livello di accesso inatteso"); return }
            accessLevel = Int(b[12])
            if accessLevel == 4 {
                loginPhase = 4; authenticationStatus = "Livello 4 confermato"
                status = "Sevcon verificata · telemetria (scale provvisorie)"
            } else if accessLevel == 0 && !loginAttempted && loginPhase == 0 {
                loginPhase = 1
            } else { fail("Accesso 4 non concesso · nessun nuovo tentativo"); return }
        } else if p.index == 0x606C && b[8] == 0x43 {
            rpm = Double(Int32(bitPattern: raw)); rpmAt = now
        } else if p.index == 0x5100 && b[8] == 0x4B {
            let low = UInt16(truncatingIfNeeded: raw)
            if p.sub == 1 { voltage = Double(low) / 16; voltageAt = now }
            else {
                let amps = Double(Int16(bitPattern: low)) / 16
                current = amps; currentAt = now
                peakDraw = max(peakDraw, amps); peakRegen = min(peakRegen, amps)
                if let power = watts, let vt = voltageAt, now.timeIntervalSince(vt) <= 1.5 {
                    if let last = lastPower {
                        let dt = now.timeIntervalSince(last.0)
                        if dt > 0 && dt <= 1.5 {
                            consumedKWh += max(0, last.1) * dt / 3_600_000
                            recoveredKWh += max(0, -last.1) * dt / 3_600_000
                        }
                    }
                    lastPower = (now, power)
                }
            }
        } else { fail("Formato SDO inatteso"); return }
        complete()
    }
}
