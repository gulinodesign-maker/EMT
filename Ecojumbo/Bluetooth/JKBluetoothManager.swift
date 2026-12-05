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


// EMT 142: independent read-only CANopen telemetry from the verified Ecojumbo.
// Every outgoing CAN frame is an SDO upload (0x40); no NMT, login or parameter writes.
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
    private static let service = CBUUID(string: "4FAFC201-1FB5-459E-8FCC-C5C9C331914B")
    private static let rx = CBUUID(string: "BEB5484A-36E1-4688-B7F5-EA07361B26A8")
    private static let tx = CBUUID(string: "BEB5483E-36E1-4688-B7F5-EA07361B26A8")
    private var central: CBCentralManager?
    private var peer: CBPeripheral?
    private var writer: CBCharacteristic?
    private var timer: Task<Void, Never>?
    private var ready = false
    private var identity = 0
    private let expected: [UInt32] = [0x1E, 0x07055012, 0x00010012, 1106200293]
    private var stage = 0
    private var pending: (index: UInt16, sub: UInt8, start: Date)?
    private var answered = false
    private var rpmAt: Date?
    private var voltageAt: Date?
    private var currentAt: Date?
    private var lastPower: (Date, Double)?
    private var nextRPM = true

    var watts: Double? {
        guard let voltage, let current else { return nil }
        return voltage * current
    }
    func speed(circumference: Double) -> Double? {
        guard circumference.isFinite, (0.5...3.5).contains(circumference) else { return nil }
        return rpm.map { abs($0) * circumference * 0.06 }
    }
    func resetTrip() {
        consumedKWh = 0; recoveredKWh = 0; peakDraw = 0; peakRegen = 0
        lastPower = nil
    }
    func start() {
        stop()
        active = true
        status = "Ricerca Waveshare"
        if central == nil { central = CBCentralManager(delegate: self, queue: .main) }
        if let central, central.state == .poweredOn {
            central.scanForPeripherals(withServices: [Self.service], options: nil)
        }
    }
    func stop() {
        active = false; ready = false; identity = 0; pending = nil; stage = 0; answered = false
        timer?.cancel(); timer = nil
        central?.stopScan()
        if let peer {
            if let writer { peer.writeValue(Data([0x0A, 0x11, 0x00]), for: writer, type: .withResponse) }
            central?.cancelPeripheralConnection(peer)
        }
        peer = nil; writer = nil
        rpm = nil; voltage = nil; current = nil; lastPower = nil
        rpmAt = nil; voltageAt = nil; currentAt = nil
        status = "CAN scollegato"
    }
    private func fail(_ message: String) { stop(); status = message }
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        guard active else { return }
        if central.state == .poweredOn { central.scanForPeripherals(withServices: [Self.service], options: nil) }
        else if central.state == .unauthorized || central.state == .unsupported || central.state == .poweredOff {
            fail("Bluetooth non disponibile")
        }
    }
    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String: Any], rssi RSSI: NSNumber) {
        guard active, peer == nil else { return }
        central.stopScan(); peer = peripheral; peripheral.delegate = self
        central.connect(peripheral, options: nil)
    }
    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        guard active, peer?.identifier == peripheral.identifier else { return }
        peripheral.discoverServices([Self.service])
    }
    func centralManager(_ central: CBCentralManager, didFailToConnect peripheral: CBPeripheral, error: Error?) {
        if active, peer?.identifier == peripheral.identifier { fail("Connessione CAN non riuscita") }
    }
    func centralManager(_ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?) {
        if active, peer?.identifier == peripheral.identifier { fail("Waveshare scollegata") }
    }
    func peripheral(_ peripheral: CBPeripheral, didDiscoverServices error: Error?) {
        guard active, peer?.identifier == peripheral.identifier else { return }
        guard error == nil, let service = peripheral.services?.first(where: { $0.uuid == Self.service }) else { fail("Servizio CAN assente"); return }
        peripheral.discoverCharacteristics([Self.rx, Self.tx], for: service)
    }
    func peripheral(_ peripheral: CBPeripheral, didDiscoverCharacteristicsFor service: CBService, error: Error?) {
        guard active, peer?.identifier == peripheral.identifier else { return }
        guard error == nil, let rx = service.characteristics?.first(where: { $0.uuid == Self.rx && $0.properties.contains(.notify) }),
              let tx = service.characteristics?.first(where: { $0.uuid == Self.tx && $0.properties.contains(.write) }) else { fail("Firmware BLE incompatibile"); return }
        writer = tx
        peripheral.setNotifyValue(true, for: rx)
    }
    func peripheral(_ peripheral: CBPeripheral, didUpdateNotificationStateFor characteristic: CBCharacteristic, error: Error?) {
        guard active, peer?.identifier == peripheral.identifier, characteristic.uuid == Self.rx else { return }
        guard error == nil, characteristic.isNotifying else { fail("Notifiche CAN non disponibili"); return }
        status = "Verifica firmware Waveshare"
        send([0x0A, 0x12])
        timer?.cancel()
        timer = Task { [weak self] in
            let start = Date()
            while !Task.isCancelled {
                guard let self, self.active else { return }
                if !self.ready && Date().timeIntervalSince(start) > 5 { self.fail("Firmware CAN 1 Mbps non verificato"); return }
                self.tick()
                do { try await Task.sleep(for: .milliseconds(100)) } catch { return }
            }
        }
    }
    private func send(_ bytes: [UInt8]) {
        if let peer, let writer { peer.writeValue(Data(bytes), for: writer, type: .withResponse) }
    }
    private func tick() {
        let now = Date()
        if let t = rpmAt, now.timeIntervalSince(t) > 1.5 { rpm = nil; rpmAt = nil }
        if let t = voltageAt, now.timeIntervalSince(t) > 1.5 { voltage = nil; voltageAt = nil; lastPower = nil }
        if let t = currentAt, now.timeIntervalSince(t) > 1.5 { current = nil; currentAt = nil; lastPower = nil }
        guard ready else { return }
        if let p = pending {
            if now.timeIntervalSince(p.start) > 1.5 { fail("Risposta SDO assente · lettura sospesa") }
            return
        }
        guard stage == 0 else { return }
        if identity < expected.count { request(0x1018, UInt8(identity + 1)); return }
        if voltageAt == nil || now.timeIntervalSince(voltageAt ?? .distantPast) >= 0.5 {
            request(0x5100, 1)
        } else if nextRPM {
            nextRPM = false; request(0x606C, 0)
        } else {
            nextRPM = true; request(0x5100, 2)
        }
    }
    private func request(_ index: UInt16, _ sub: UInt8) {
        // This function is private and the allowlist cannot be changed by the UI.
        guard (index == 0x1018 && (1...4).contains(sub)) ||
              (identity == expected.count && ((index == 0x606C && sub == 0) ||
                (index == 0x5100 && (1...2).contains(sub)))) else { return }
        pending = (index, sub, Date()); answered = false; stage = 1
        send([0x0A, 0x11, 0x01])
    }
    func peripheral(_ peripheral: CBPeripheral, didWriteValueFor characteristic: CBCharacteristic, error: Error?) {
        guard active, peer?.identifier == peripheral.identifier, characteristic.uuid == Self.tx else { return }
        if error != nil { fail("Errore BLE · lettura sospesa"); return }
        guard let p = pending else { return }
        switch stage {
        case 1:
            stage = 2
            send([0x0A, 0x0C, 0, 0, 0x06, 0x01, 0, 0x40,
                  UInt8(p.index & 255), UInt8(p.index >> 8), p.sub, 0, 0, 0, 0])
        case 2: stage = 3; send([0x0A, 0x11, 0])
        case 3:
            stage = 0
            if answered { pending = nil }
        default: break
        }
    }
    func peripheral(_ peripheral: CBPeripheral, didUpdateValueFor characteristic: CBCharacteristic, error: Error?) {
        guard active, peer?.identifier == peripheral.identifier, characteristic.uuid == Self.rx,
              error == nil, let data = characteristic.value else { return }
        if !ready {
            if let info = String(data: data, encoding: .utf8),
               info.contains("SEVCON BLE CAN 1M RX TX READY") || info.contains("SEVCON 1M RX TX READY") {
                ready = true; status = "Identificazione Sevcon"
            }
            return
        }
        guard let p = pending, !answered else { return }
        let b = [UInt8](data)
        guard b.count == 16, b[0] == 0x0A, b[1] == 0x0E,
              b[2] == 0, b[3] == 0, b[4] == 5, b[5] == 0x81, b[6] == 0, b[7] == 8,
              b[9] == UInt8(p.index & 255), b[10] == UInt8(p.index >> 8), b[11] == p.sub else { return }
        if b[8] == 0x80 { fail("SDO rifiutato · lettura sospesa"); return }
        let raw = UInt32(b[12]) | (UInt32(b[13]) << 8) | (UInt32(b[14]) << 16) | (UInt32(b[15]) << 24)
        let now = Date()
        if p.index == 0x1018 {
            guard b[8] == 0x43, identity < expected.count, raw == expected[identity] else { fail("Identità Sevcon diversa da quella verificata"); return }
            identity += 1
            if identity == expected.count { status = "Sevcon verificata · scale provvisorie" }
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
        answered = true
        if stage == 0 { pending = nil }
    }
}
