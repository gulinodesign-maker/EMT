import Foundation
import CoreBluetooth
import Network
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



// BEGIN CAN BATTERY MODEL 144
// Local estimate only. No controller/BMS dependency.
struct EMTBatteryEstimate: Codable {
    var nominalAh = 45.0
    var usableAh = 45.0
    var nominalV = 60.0
    var chemistry = "Non definita"
    var initialWhPerKm = 54.0 // legacy stored field; no longer used for range
    struct VoltagePoint: Codable {
        let percent: Double
        let volts: Double
    }
    // Optional for compatibility with saved estimates from older releases.
    var learnedVoltagePoints: [VoltagePoint]?
    var seriesCells: Int? // nil = inferred from nominal voltage; user can override
    var provisionalSOC: Bool? // optional for backwards-compatible decoding
    var reservePercent = 10.0
    var remainingAh: Double?
    var lastAnchor: Date?
    var lastSample: Date?
    var uncertainCoverage = false
    var possibleCharge = false
    var restVoltage: Double?
    var restAt: Date?
    // Exponentially weighted wheel-distance/energy, with roughly 10 km memory.
    var recentKm = 0.0
    var recentWh = 0.0
    var observedKm = 0.0
    var soc: Double? { remainingAh.map { min(1, max(0, $0 / usableAh)) } }
    var learnedWhPerKm: Double? {
        guard observedKm >= 1, recentKm >= 0.5 else { return nil }
        let value = recentWh / recentKm
        return value.isFinite && (10...300).contains(value) ? value : nil
    }
    var whPerKm: Double { learnedWhPerKm ?? initialWhPerKm }
    var remainingKm: Double? {
        guard let remainingAh, let consumption = learnedWhPerKm else { return nil }
        return max(0, remainingAh - usableAh * reservePercent / 100) * nominalV / consumption
    }
    var valid: Bool {
        guard nominalAh.isFinite, usableAh.isFinite, nominalV.isFinite,
              (1...500).contains(nominalAh), (1...nominalAh).contains(usableAh),
              (12...120).contains(nominalV), initialWhPerKm.isFinite, (10...300).contains(initialWhPerKm),
              reservePercent.isFinite, (0...30).contains(reservePercent),
              recentKm.isFinite, recentKm >= 0, recentWh.isFinite,
              observedKm.isFinite, observedKm >= 0 else { return false }
        if let remainingAh, !remainingAh.isFinite || !(0...usableAh).contains(remainingAh) { return false }
        if let restVoltage, !restVoltage.isFinite || !(0...160).contains(restVoltage) { return false }
        return true
    }
    mutating func configure(nominal: Double, usable: Double, volts: Double, chemistry: String,
                            consumption: Double, reserve: Double, series: Int? = nil) {
        var next = self
        next.nominalAh = nominal; next.usableAh = usable; next.nominalV = volts
        next.chemistry = chemistry; next.initialWhPerKm = consumption; next.reservePercent = reserve
        next.seriesCells = series.flatMap { (1...60).contains($0) ? $0 : nil }
        let changedPack = nominal != nominalAh || usable != usableAh || volts != nominalV || chemistry != self.chemistry || next.seriesCells != seriesCells
        if changedPack {
            next.learnedVoltagePoints = nil; next.provisionalSOC = nil
            next.remainingAh = nil; next.lastAnchor = nil; next.lastSample = nil
            next.recentWh = 0; next.recentKm = 0; next.observedKm = 0
            next.restVoltage = nil; next.restAt = nil; next.possibleCharge = false; next.uncertainCoverage = false
        }
        if next.valid { self = next }
    }
    mutating func learnVoltage(volts: Double) {
        guard let soc, lastAnchor != nil, provisionalSOC != true, !uncertainCoverage, !possibleCharge,
              volts.isFinite, (1...160).contains(volts) else { return }
        let percent = soc * 100
        var points = (learnedVoltagePoints ?? []).filter {
            $0.percent.isFinite && (0...100).contains($0.percent) &&
            $0.volts.isFinite && (1...160).contains($0.volts)
        }
        // Keep separate reference points, never overwrite a point repeatedly.
        guard !points.contains(where: { abs($0.percent - percent) < 10 }) else { return }
        points.append(VoltagePoint(percent: percent, volts: volts))
        learnedVoltagePoints = Array(points.sorted { $0.percent < $1.percent }.prefix(12))
    }
    func voltageProposal(volts: Double) -> Double? {
        guard volts.isFinite, let stored = learnedVoltagePoints else { return nil }
        let points = stored.filter {
            $0.percent.isFinite && (0...100).contains($0.percent) &&
            $0.volts.isFinite && (1...160).contains($0.volts)
        }.sorted { $0.percent < $1.percent }
        guard points.count >= 2 else { return nil }
        // Reject inconsistent data and extrapolation; LFP flat regions are especially ambiguous.
        for (low, high) in zip(points, points.dropFirst()) {
            guard high.volts > low.volts else { return nil }
        }
        for (low, high) in zip(points, points.dropFirst()) where volts >= low.volts && volts <= high.volts {
            let span = high.volts - low.volts
            let percentSpan = high.percent - low.percent
            guard percentSpan > 0, span >= (chemistry == "LiFePO4" ? 1.0 : 0.6),
                  span / percentSpan >= (chemistry == "LiFePO4" ? 0.04 : 0.025) else { return nil }
            return low.percent + (volts - low.volts) / span * percentSpan
        }
        return nil
    }
    // Generic, illustrative rested-cell curves; never used as BMS measurements or limits.
    // Approximate profile only; LiFePO4 plateau, temperature and load create large uncertainty.
    var effectiveSeriesCells: Int? {
        if let seriesCells, (1...60).contains(seriesCells) { return seriesCells }
        let nominalCell: Double
        switch chemistry {
        case "LiFePO4": nominalCell = 3.2
        case "Li-ion NMC/NCA": nominalCell = 3.7
        case "Piombo": nominalCell = 2.0
        default: return nil
        }
        let ratio = nominalV / nominalCell
        guard ratio.isFinite, (1...60).contains(ratio), abs(ratio - ratio.rounded()) <= 0.30 else { return nil }
        return Int(ratio.rounded())
    }
    func initialVoltageProposal(volts: Double) -> Double? {
        guard volts.isFinite, let cells = effectiveSeriesCells else { return nil }
        let v = volts / Double(cells)
        let curve: [(Double, Double)]
        let plausible: ClosedRange<Double>
        switch chemistry {
        case "LiFePO4":
            curve = [(2.95, 5), (3.20, 10), (3.25, 25), (3.28, 40), (3.30, 55), (3.32, 70), (3.34, 85), (3.45, 95)]
            plausible = 2.5...3.7
        case "Li-ion NMC/NCA":
            curve = [(3.2, 5), (3.5, 10), (3.60, 20), (3.70, 40), (3.80, 60), (3.95, 80), (4.15, 95)]
            plausible = 2.5...4.25
        case "Piombo":
            curve = [(1.95, 5), (2.00, 25), (2.04, 50), (2.08, 75), (2.13, 95)]
            plausible = 1.65...2.5
        default: return nil
        }
        guard plausible.contains(v) else { return nil }
        if v <= curve[0].0 { return curve[0].1 }
        if let last = curve.last, v >= last.0 { return last.1 }
        for (lo, hi) in zip(curve, curve.dropFirst()) where v >= lo.0 && v <= hi.0 {
            return lo.1 + (v - lo.0) / (hi.0 - lo.0) * (hi.1 - lo.1)
        }
        return nil
    }
    @discardableResult
    mutating func seedSOC(volts: Double, at: Date) -> Bool {
        guard soc == nil, let percent = voltageProposal(volts: volts) ?? initialVoltageProposal(volts: volts) else { return false }
        synchronize(percent: percent, at: at)
        provisionalSOC = true
        uncertainCoverage = true
        return true
    }
    // Only at a qualifying rest interval; limit corrections to avoid voltage-induced jumps.
    @discardableResult
    mutating func refineSOC(volts: Double, at: Date) -> Bool {
        if soc == nil { return seedSOC(volts: volts, at: at) }
        guard provisionalSOC == true || uncertainCoverage || possibleCharge, let soc else { return false }
        let learned = voltageProposal(volts: volts)
        guard let target = learned ?? initialVoltageProposal(volts: volts) else { return false }
        let weight = learned != nil ? 0.20 : (chemistry == "LiFePO4" ? 0.05 : 0.10)
        let delta = min(3.0, max(-3.0, (target - soc * 100) * weight))
        remainingAh = min(usableAh, max(0, usableAh * (soc * 100 + delta) / 100))
        return true
    }
    mutating func synchronize(percent: Double, at: Date) {
        guard percent.isFinite, (0...100).contains(percent) else { return }
        remainingAh = usableAh * percent / 100
        lastAnchor = at; lastSample = nil
        possibleCharge = false; uncertainCoverage = false; provisionalSOC = false
        restVoltage = nil; restAt = nil
    }
    mutating func integrateCharge(amps: Double, seconds: Double, at: Date) {
        guard amps.isFinite, seconds.isFinite, seconds > 0, seconds <= 2.5 else { return }
        if let remainingAh {
            // Positive = discharge; negative = regeneration. Charge acceptance is estimated.
            self.remainingAh = min(usableAh, max(0, remainingAh - amps * seconds / 3600))
        }
        lastSample = at
    }
    mutating func integrateRange(watts: Double, km: Double, seconds: Double) {
        guard watts.isFinite, km.isFinite, km >= 0, seconds.isFinite,
              seconds > 0, seconds <= 2.5 else { return }
        let decay = exp(-km / 10)
        recentKm = recentKm * decay + km
        recentWh = recentWh * decay + watts * seconds / 3600
        observedKm += km
        // Limit pathological accumulation while stationary.
        recentWh = min(3000, max(-3000, recentWh))
    }
    mutating func noteGap() {
        if remainingAh != nil && lastSample != nil { uncertainCoverage = true }
    }
    mutating func observeRest(volts: Double, at: Date, previous: (Double, Date)?) {
        guard volts.isFinite, (1...160).contains(volts) else { return }
        if let previous, at.timeIntervalSince(previous.1) >= 300,
           volts - previous.0 >= 2.0 {
            possibleCharge = true; if remainingAh != nil { uncertainCoverage = true }
        }
        // Never derive an absolute SOC or automatically increase SOC from voltage.
        restVoltage = volts; restAt = at
    }
}
// END CAN BATTERY MODEL 144


// BEGIN REST COUNTDOWN 149
// Only fresh, distinct current samples count. Monotonic time, no synthetic samples.
struct EMTRestCountdown {
    static let duration = 60.0
    private(set) var elapsed = 0.0
    private(set) var averageVoltage: Double?
    private var start: Double?
    private var last: Double?
    private var minV = 0.0
    private var maxV = 0.0
    private var sumV = 0.0
    private var count = 0
    mutating func reset() { self = Self() }
    // Return true only after a continuous qualifying interval of distinct samples.
    mutating func sample(at time: Double, volts: Double) -> Bool {
        guard time.isFinite, volts.isFinite, (1...160).contains(volts) else { reset(); return false }
        if let last, time <= last { return elapsed >= Self.duration }
        if let last, time - last > 3.0 { reset() }
        if start != nil && max(maxV, volts) - min(minV, volts) > 0.6 { reset() }
        if start == nil { start = time; minV = volts; maxV = volts }
        minV = min(minV, volts); maxV = max(maxV, volts)
        last = time
        sumV += volts; count += 1
        averageVoltage = sumV / Double(count)
        elapsed = min(Self.duration, max(0, time - (start ?? time)))
        return elapsed >= Self.duration
    }
}
// END REST COUNTDOWN 149

// EMT 143: telemetry only, with the single documented session authentication
// used on this exact Ecojumbo in SEVCON Manager. No configuration downloads,
// NMT commands, persistence commands or arbitrary CAN transmit interface.
@MainActor
final class EMTSevconReader: NSObject, ObservableObject, @preconcurrency CBCentralManagerDelegate, @preconcurrency CBPeripheralDelegate {
    @Published private(set) var status = "CAN scollegato"
    @Published private(set) var rpm: Double?
    @Published private(set) var tripRPMSample151: EMTRPMSample151?
    @Published private(set) var voltage: Double?
    @Published private(set) var current: Double?
    @Published private(set) var consumedKWh = 0.0
    @Published private(set) var recoveredKWh = 0.0
    @Published private(set) var peakDraw = 0.0
    @Published private(set) var peakRegen = 0.0
    @Published private(set) var active = false
    @Published private(set) var bluetoothConnected = false
    @Published private(set) var canWiFi152 = UserDefaults.standard.bool(forKey: "ecojumbo.can.wifi152")
    func connectUsing152(_ wifi: Bool) {
        if canWiFi152 == wifi && active && !terminal { return }
        stop()
        canWiFi152 = wifi
        UserDefaults.standard.set(wifi, forKey: "ecojumbo.can.wifi152")
        start()
    }
    private lazy var wifi152 = WaveshareWiFiLink152(onReady: { [weak self] in
        guard let self, self.active, self.canWiFi152 else { return }
        self.bluetoothConnected = true
        self.status = "Wi-Fi connesso · verifica firmware"
        self.stage = 4; self.statusAck = false
        self.send([0x0A, 0x12])
    }, onMessage: { [weak self] data in
        guard let self, self.active, self.canWiFi152 else { return }
        self.processBridgeData152(data)
    }, onAck: { [weak self] in
        guard let self, self.active, self.canWiFi152 else { return }
        self.processWriteAck152(nil)
    }, onFailure: { [weak self] message in
        guard let self, self.active, self.canWiFi152 else { return }
        self.fail(message, reconnect: true)
    })
    @Published private(set) var canIdentified = false
    @Published private(set) var accessLevel: Int?
    @Published private(set) var telemetryActive = false
    @Published private(set) var authenticationStatus = "Non verificata"
    @Published private(set) var batteryEstimate = EMTSevconReader.loadBatteryEstimate()
    private static let batteryKey = "ecojumbo.can.batteryEstimate.v1"
    private var chargeSample: (date: Date, amps: Double)?
    private var rangeSample: (date: Date, watts: Double, speed: Double)?
    private var lastBatterySave = Date.distantPast
    private var previousRest: (Double, Date)?
    private var passiveRest = EMTRestCountdown()
    private var requestedRest = EMTRestCountdown()
    private var lastRestCurrentAt: Date?
    private var autoStarted: Double?
    @Published private(set) var autoEstimateRunning = false
    @Published private(set) var autoEstimateSeconds = 60
    @Published private(set) var autoEstimateMessage = ""
    private var lowLoadLimit: Double { min(3, max(1.5, batteryEstimate.usableAh * 0.03)) }
    private var restChecked = false
    private static func loadBatteryEstimate() -> EMTBatteryEstimate {
        guard let data = UserDefaults.standard.data(forKey: batteryKey),
              var estimate = try? JSONDecoder().decode(EMTBatteryEstimate.self, from: data),
              estimate.valid else { return EMTBatteryEstimate() }
        estimate.noteGap()
        return estimate
    }
    private func persistBattery(force: Bool = false) {
        let now = Date()
        guard force || now.timeIntervalSince(lastBatterySave) >= 5 else { return }
        if let data = try? JSONEncoder().encode(batteryEstimate) {
            UserDefaults.standard.set(data, forKey: Self.batteryKey)
            lastBatterySave = now
        }
    }
    func configureBattery(nominal: Double, usable: Double, volts: Double, chemistry: String,
                          consumption: Double, reserve: Double, series: Int? = nil) {
        cancelAutomaticSOC(message: "Configurazione modificata")
        autoEstimateMessage = ""
        passiveRest.reset()
        batteryEstimate.configure(nominal: nominal, usable: usable, volts: volts,
                                  chemistry: chemistry, consumption: consumption, reserve: reserve, series: series)
        if batteryEstimate.lastAnchor == nil {
            chargeSample = nil; rangeSample = nil; previousRest = nil
        }
        persistBattery(force: true)
    }
    func synchronizeBattery(percent: Double) {
        cancelAutomaticSOC(message: "Carica sincronizzata")
        autoEstimateMessage = ""
        passiveRest.reset()
        batteryEstimate.synchronize(percent: percent, at: Date())
        chargeSample = nil; rangeSample = nil; previousRest = nil
        persistBattery(force: true)
    }
    func startAutomaticSOC() {
        guard !autoEstimateRunning else { return }
        guard telemetryActive, accessLevel == 4 else {
            autoEstimateMessage = "Collega la centralina prima di avviare la stima."; return
        }
        if batteryEstimate.soc == nil, let voltage, let vt = voltageAt, Date().timeIntervalSince(vt) <= 3 {
            if batteryEstimate.seedSOC(volts: voltage, at: Date()) { persistBattery(force: true) }
        }
        requestedRest.reset()
        autoEstimateSeconds = 60
        autoEstimateMessage = "Affinamento facoltativo · scooter fermo"
        autoStarted = ProcessInfo.processInfo.systemUptime
        autoEstimateRunning = true
    }
    func cancelAutomaticSOC(message: String = "Stima annullata") {
        guard autoEstimateRunning else { return }
        autoEstimateRunning = false; autoStarted = nil
        requestedRest.reset(); autoEstimateSeconds = 60
        autoEstimateMessage = message
    }
    private func invalidateRest(_ reason: String) {
        passiveRest.reset(); requestedRest.reset()
        if autoEstimateRunning {
            if autoEstimateSeconds != 60 { autoEstimateSeconds = 60 }
            if autoEstimateMessage != reason { autoEstimateMessage = reason }
        }
    }
    private func updateRestCountdown(now: Date) {
        let uptime = ProcessInfo.processInfo.systemUptime
        if let started = autoStarted, uptime - started >= 180 {
            cancelAutomaticSOC(message: "Stima non completata: " + autoEstimateMessage)
        }
        guard accessLevel == 4, let voltage, let amps = current, let rpm,
              let vt = voltageAt, let rt = rpmAt, let ct = currentAt,
              now.timeIntervalSince(vt) <= 3, now.timeIntervalSince(rt) <= 3,
              now.timeIntervalSince(ct) <= 3,
              voltage.isFinite, (1...160).contains(voltage),
              rpm.isFinite, amps.isFinite else {
            invalidateRest("Attendo dati CAN aggiornati"); return
        }
        if batteryEstimate.seedSOC(volts: voltage, at: now) {
            persistBattery(force: true)
        }
        guard abs(rpm) <= 1 else { invalidateRest("Scooter in movimento"); return }
        guard abs(amps) <= lowLoadLimit else {
            invalidateRest(String(format: "Carico %.1f A · limite %.1f A", abs(amps), lowLoadLimit)); return
        }
        guard lastRestCurrentAt != ct else { return }
        lastRestCurrentAt = ct
        // Learning no longer depends on the stricter range/power integration window.
        let passiveReady = passiveRest.sample(at: uptime, volts: voltage)
        if passiveReady, let mean = passiveRest.averageVoltage {
            batteryEstimate.observeRest(volts: mean, at: now, previous: restChecked ? nil : previousRest)
            restChecked = true
            batteryEstimate.learnVoltage(volts: mean)
            _ = batteryEstimate.refineSOC(volts: mean, at: now)
            passiveRest.reset()
            persistBattery()
        }
        guard autoEstimateRunning else { return }
        let previousElapsed = requestedRest.elapsed
        let complete = requestedRest.sample(at: uptime, volts: voltage)
        let seconds = max(0, Int(ceil(EMTRestCountdown.duration - requestedRest.elapsed)))
        if autoEstimateSeconds != seconds { autoEstimateSeconds = seconds }
        let message = requestedRest.elapsed < previousElapsed
            ? "Tensione variabile o pausa nei dati · riparto"
            : String(format: "%.1f V · %.1f A · scooter fermo", voltage, amps)
        if autoEstimateMessage != message { autoEstimateMessage = message }
        guard complete, let mean = requestedRest.averageVoltage else { return }
        autoEstimateRunning = false; autoStarted = nil; autoEstimateSeconds = 0
        if !batteryEstimate.uncertainCoverage, !batteryEstimate.possibleCharge, let soc = batteryEstimate.soc {
            autoEstimateMessage = String(format: "Carica già stimata dal CAN: ~%.0f%%", soc * 100)
        } else if let soc = batteryEstimate.soc {
            autoEstimateMessage = String(format: "Stima corrente: ~%.0f%% · affinamento progressivo", soc * 100)
        } else if batteryEstimate.seedSOC(volts: mean, at: now), let soc = batteryEstimate.soc {
            persistBattery(force: true)
            autoEstimateMessage = String(format: "Stima iniziale: ~%.0f%% · indicativa", soc * 100)
        } else {
            autoEstimateMessage = "Verifica chimica, celle in serie e tensione reale del pacco."
        }
    }
    func applyAutomaticSOC(percent: Double) {
        batteryEstimate.synchronize(percent: percent, at: Date())
        batteryEstimate.uncertainCoverage = true; batteryEstimate.provisionalSOC = true
        chargeSample = nil; rangeSample = nil; previousRest = nil
        passiveRest.reset()
        persistBattery(force: true)
    }
    private func updateBattery(amps: Double, now: Date) {
        if let previous = chargeSample {
            let dt = now.timeIntervalSince(previous.date)
            if dt > 0 && dt <= 2.5 {
                batteryEstimate.integrateCharge(amps: (previous.amps + amps) / 2, seconds: dt, at: now)
            } else { batteryEstimate.noteGap() }
        }
        if chargeSample == nil, let anchor = batteryEstimate.lastAnchor,
           now.timeIntervalSince(batteryEstimate.lastSample ?? anchor) > 300 {
            batteryEstimate.uncertainCoverage = true
        }
        chargeSample = (now, amps)
        let stored = UserDefaults.standard.double(forKey: "ecojumbo.can.circumference")
        let circumference = (0.5...3.5).contains(stored) ? stored : Double.pi * ((13 * 25.4 + 2 * 130 * 0.60) / 1000)
        if let voltage, let vt = voltageAt, let rt = rpmAt, let rpm,
           now.timeIntervalSince(vt) <= 1.5, now.timeIntervalSince(rt) <= 1.5 {
            let speed = abs(rpm) * circumference * 0.06
            let watts = voltage * amps
            if let previous = rangeSample {
                let dt = now.timeIntervalSince(previous.date)
                if dt > 0 && dt <= 2.5 {
                    let km = (previous.speed + speed) / 2 * dt / 3600
                    batteryEstimate.integrateRange(watts: (previous.watts + watts) / 2, km: km, seconds: dt)
                }
            }
            rangeSample = (now, watts, speed)
        } else { rangeSample = nil }
        persistBattery()
    }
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
    @Published private(set) var terminal = false
    var sessionButtonTitle: String {
        if telemetryActive { return "Disconnetti" }
        if active && !terminal { return "Interrompi" }
        return "Avvia sessione"
    }
    var sessionButtonSymbol: String {
        if telemetryActive { return "power" }
        if active && !terminal { return "stop.circle" }
        return "link"
    }
    func toggleSession() {
        if active && !terminal { stop() } else { start() }
    }
    private var attemptAt = Date()
    private var identity = 0
    private let expected: [UInt32] = [0x1E, 0x07055012, 0x00010012, 1106200293]
    private var firmware = [UInt8]()
    private var firmwarePhase = 0
    private var firmwareLength: Int?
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
    func start() {
        guard !active || terminal else { return }
        stop()
        active = true
        controllerWanted = true
        beginConnection()
    }
    private func clearLive() {
        cancelAutomaticSOC(message: "Collegamento interrotto. Riprova Stima auto.")
        passiveRest.reset(); lastRestCurrentAt = nil
        if chargeSample != nil { batteryEstimate.noteGap(); persistBattery(force: true) }
        chargeSample = nil; rangeSample = nil
        tripRPMSample151 = nil
        rpm = nil; voltage = nil; current = nil; lastPower = nil
        rpmAt = nil; voltageAt = nil; currentAt = nil; telemetryActive = false
    }
    private func clearLink() {
        timer?.cancel(); timer = nil
        wifi152.stop()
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
        firmware = []; firmwarePhase = 0; firmwareLength = nil; loginPhase = 0; loginAttempted = false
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
        previousRest = nil
        if let volts = batteryEstimate.restVoltage, let date = batteryEstimate.restAt {
            previousRest = (volts, date)
        }
        restChecked = false
        status = canWiFi152 ? "Connessione Wi-Fi · ECOJUMBO-CAN" : "Ricerca Waveshare"
        if canWiFi152 { wifi152.start() }
        else { central = CBCentralManager(delegate: self, queue: .main) }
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
        if canWiFi152 { wifi152.send(bytes); return }
        if let peer, let writer { peer.writeValue(Data(bytes), for: writer, type: .withResponse) }
    }
    private func tick() {
        let now = Date()
        if let t = rpmAt, now.timeIntervalSince(t) > 3 { rpm = nil; rpmAt = nil; tripRPMSample151 = nil }
        if let t = voltageAt, now.timeIntervalSince(t) > 3 { voltage = nil; voltageAt = nil; lastPower = nil }
        if let t = currentAt, now.timeIntervalSince(t) > 3 { current = nil; currentAt = nil; lastPower = nil }
        telemetryActive = rpm != nil && voltage != nil && current != nil
        updateRestCountdown(now: now)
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
        guard active, !canWiFi152, peer === peripheral, characteristic.uuid == Self.tx else { return }
        processWriteAck152(error)
    }
    private func processWriteAck152(_ error: Error?) {
        if error != nil { fail("Errore bridge · richiesta sospesa", reconnect: true); return }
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
        guard active, !canWiFi152, peer === peripheral, characteristic.uuid == Self.rx, error == nil,
              let data = characteristic.value else { return }
        processBridgeData152(data)
    }
    private func processBridgeData152(_ data: Data) {
        if let info = String(data: data, encoding: .utf8) {
            if info.contains("SEVCON BLE CAN 1M RX TX READY") || info.contains("SEVCON 1M RX TX READY") {
                if !ready {
                    ready = true
                    status = "Bridge 1 Mbps · identificazione CAN"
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
            // CANopen segmented upload: validate toggle, final segment and
            // unused bytes instead of assuming exactly one server opcode.
            let cmd = b[8]
            let expectedToggle: UInt8 = firmwarePhase == 1 ? 0 : 1
            guard (cmd & 0xE0) == 0, (cmd >> 4) & 1 == expectedToggle else {
                fail("Segmento firmware inatteso"); return
            }
            let last = (cmd & 1) != 0
            let unused = Int((cmd >> 1) & 7)
            guard unused <= 6, last || unused == 0 else { fail("Segmento firmware non valido"); return }
            firmware += Array(b[9..<(16 - unused)])
            guard firmware.count <= 10, firmwareLength.map({ firmware.count <= $0 }) ?? true else {
                fail("Lunghezza firmware non valida"); return
            }
            if last {
                guard firmwareLength.map({ firmware.count == $0 }) ?? true,
                      firmware == Array("UK0319A44".utf8) + [0] else {
                    fail("Firmware Sevcon non corrispondente"); return
                }
                firmwarePhase = 3
            } else {
                guard firmwarePhase == 1, firmware.count == 7 else { fail("Troppi segmenti firmware"); return }
                firmwarePhase = 2
            }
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
            guard (b[8] == 0x41 && raw == 10) || b[8] == 0x40 else {
                fail("Formato firmware Sevcon inatteso"); return
            }
            firmwareLength = b[8] == 0x41 ? Int(raw) : nil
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
            if accessLevel == 4 && canIdentified && firmwarePhase == 3 {
                tripRPMSample151 = EMTRPMSample151(rpm: Double(Int32(bitPattern: raw)), date: now)
            }
        } else if p.index == 0x5100 && b[8] == 0x4B {
            let low = UInt16(truncatingIfNeeded: raw)
            if p.sub == 1 { voltage = Double(low) / 16; voltageAt = now }
            else {
                let amps = Double(Int16(bitPattern: low)) / 16
                current = amps; currentAt = now
                updateBattery(amps: amps, now: now)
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


// Same TCP wire format as SEVCON Manager 86. Requires compatible Waveshare firmware.
// No CAN command is acknowledged based on TCP delivery alone.
@MainActor
private final class WaveshareWiFiLink152 {
    private var connection: NWConnection?
    private var generation = UUID()
    private var buffer = Data()
    private var greeted = false
    private var sequence: UInt32 = 0
    private var pending: UInt32?
    private var timeout: Task<Void, Never>?
    private let onReady: () -> Void
    private let onMessage: (Data) -> Void
    private let onAck: () -> Void
    private let onFailure: (String) -> Void
    init(onReady: @escaping () -> Void, onMessage: @escaping (Data) -> Void,
         onAck: @escaping () -> Void, onFailure: @escaping (String) -> Void) {
        self.onReady = onReady; self.onMessage = onMessage
        self.onAck = onAck; self.onFailure = onFailure
    }
    func start() {
        stop()
        let g = generation
        let parameters = NWParameters.tcp
        parameters.requiredInterfaceType = .wifi
        let c = NWConnection(host: "192.168.4.1", port: 8765, using: parameters)
        connection = c
        c.stateUpdateHandler = { [weak self] state in
            Task { @MainActor in
                guard let self, self.generation == g else { return }
                switch state {
                case .ready: self.receive(g)
                case .failed, .cancelled: self.fail("Wi-Fi Waveshare interrotto")
                default: break
                }
            }
        }
        c.start(queue: .main)
        armTimeout(g, seconds: 10)
    }
    func stop() {
        generation = UUID(); timeout?.cancel(); timeout = nil
        connection?.stateUpdateHandler = nil; connection?.cancel(); connection = nil
        buffer.removeAll(); greeted = false; pending = nil; sequence = 0
    }
    private func fail(_ message: String) { stop(); onFailure(message) }
    private func armTimeout(_ g: UUID, seconds: UInt64) {
        timeout?.cancel()
        timeout = Task { [weak self] in
            do { try await Task.sleep(nanoseconds: seconds * 1_000_000_000) } catch { return }
            guard let self, self.generation == g else { return }
            self.fail("Timeout Wi-Fi Waveshare · comando non ripetuto")
        }
    }
    func send(_ bytes: [UInt8]) {
        guard let c = connection, greeted, pending == nil, !bytes.isEmpty, bytes.count <= 64 else {
            fail("Wi-Fi Waveshare non pronto o comando pendente"); return
        }
        sequence &+= 1; let id = sequence; pending = id
        let body = [UInt8(1), UInt8(truncatingIfNeeded: id >> 24), UInt8(truncatingIfNeeded: id >> 16), UInt8(truncatingIfNeeded: id >> 8), UInt8(truncatingIfNeeded: id)] + bytes
        let packet = Data([UInt8(body.count >> 8), UInt8(body.count & 255)] + body)
        let g = generation; armTimeout(g, seconds: 5)
        c.send(content: packet, completion: .contentProcessed { [weak self] error in
            if error != nil { Task { @MainActor in
                guard let self, self.generation == g else { return }
                self.fail("Errore invio Wi-Fi Waveshare")
            } }
        })
    }
    private func receive(_ g: UUID) {
        connection?.receive(minimumIncompleteLength: 1, maximumLength: 4096) { [weak self] data, _, complete, error in
            Task { @MainActor in
                guard let self, self.generation == g else { return }
                if complete || error != nil { self.fail("Wi-Fi Waveshare scollegato"); return }
                if let data { self.buffer.append(data) }
                while self.generation == g && self.buffer.count >= 2 {
                    let n = Int(self.buffer[self.buffer.startIndex]) * 256 + Int(self.buffer[self.buffer.startIndex + 1])
                    guard (1...512).contains(n) else { self.fail("Protocollo Wi-Fi incompatibile"); return }
                    guard self.buffer.count >= n + 2 else { break }
                    let b = Array(self.buffer.dropFirst(2).prefix(n)); self.buffer.removeFirst(n + 2)
                    self.handle(b)
                }
                if self.generation == g { self.receive(g) }
            }
        }
    }
    private func handle(_ b: [UInt8]) {
        guard greeted else {
            guard b.first == 4, String(bytes: b.dropFirst(), encoding: .utf8) == "ECOJUMBO-CAN WIFI/1" else { fail("Firmware Wi-Fi Waveshare incompatibile"); return }
            greeted = true; timeout?.cancel(); timeout = nil; onReady(); return
        }
        if b.first == 2, b.count > 1 { onMessage(Data(b.dropFirst())); return }
        if b.first == 3, b.count == 6 {
            let id = b[1...4].reduce(UInt32(0)) { ($0 << 8) | UInt32($1) }
            guard pending == id, b[5] == 0 else { fail("Conferma Wi-Fi non valida"); return }
            pending = nil; timeout?.cancel(); timeout = nil; onAck(); return
        }
        fail("Messaggio Wi-Fi non valido")
    }
}
