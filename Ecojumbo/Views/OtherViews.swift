import SwiftUI
import Charts

// Guida contestuale: descrizioni tecniche e avvertenze disponibili a richiesta,
// senza occupare spazio permanente nelle schermate operative.
struct EcoInfoIcon: View {
    let title: String
    let message: String
    @State private var isPresented = false

    var body: some View {
        Button { isPresented = true } label: {
            Image(systemName: "info.circle")
                .foregroundStyle(.secondary)
                .font(.subheadline)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Informazioni: " + title)
        .accessibilityHint(message)
        .alert(title, isPresented: $isPresented) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(message)
        }
    }
}

struct TrendsView: View {
    @EnvironmentObject private var bluetooth: JKBluetoothManager
    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                if bluetooth.session.points.isEmpty {
                    ContentUnavailableView("Nessun dato registrato", systemImage: "chart.xyaxis.line",
                                           description: Text("In attesa dei dati BMS"))
                } else {
                    TrendChart(title: "Tensione batteria", points: bluetooth.session.points, type: .voltage)
                    TrendChart(title: "Corrente batteria", points: bluetooth.session.points, type: .current)
                    EcoCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Consumi della sessione").font(.headline)
                            row("Energia uscita", String(format: "%.3f kWh", bluetooth.session.dischargedKWh))
                            row("Energia ingresso", String(format: "%.3f kWh", bluetooth.session.chargedKWh))
                            row("Capacità uscita", String(format: "%.2f Ah", bluetooth.session.dischargedAh))
                            row("Capacità ingresso", String(format: "%.2f Ah", bluetooth.session.chargedAh))
                            EcoInfoIcon(title: "Energia", message: "L'energia in ingresso comprende ricarica e rigenerazione; senza un segnale del veicolo non è possibile distinguerle.")
                        }
                    }
                    Button(role: .destructive) { bluetooth.session.reset() } label: {
                        Label("Azzera sessione", systemImage: "trash")
                    }
                    .buttonStyle(.bordered)
                }
            }.padding(16)
        }
        .background(Color.ecoBackground)
        .navigationTitle("Grafici")
    }

    private func row(_ name: String, _ value: String) -> some View {
        HStack { Text(name).foregroundStyle(.secondary); Spacer(); Text(value).monospacedDigit() }
            .font(.subheadline)
    }
}

private struct TrendChart: View {
    enum ChartType { case voltage, current }
    let title: String
    let points: [RidePoint]
    let type: ChartType
    var body: some View {
        EcoCard {
            VStack(alignment: .leading, spacing: 14) {
                Text(title).font(.headline)
                Chart(points) { point in
                    LineMark(x: .value("Tempo", point.timestamp),
                             y: .value("Valore", type == .voltage ? point.voltage : point.current))
                        .foregroundStyle(type == .voltage ? Color.ecoGreen : Color.cyan)
                        .interpolationMethod(.linear)
                }
                .frame(height: 200)
                HStack {
                    Text(type == .voltage ? "V" : "A")
                        .font(.footnote).foregroundStyle(.secondary)
                    if type == .current {
                        EcoInfoIcon(title: "Corrente", message: "Corrente positiva: carica. Corrente negativa: scarica.")
                    }
                }
            }
        }
    }
}

struct BluetoothView: View {
    @EnvironmentObject private var bluetooth: JKBluetoothManager

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                EcoCard {
                    VStack(alignment: .leading, spacing: 10) {
                        Label("Connessione BMS", systemImage: "antenna.radiowaves.left.and.right")
                            .font(.headline)
                        Text(bluetooth.state).font(.subheadline).foregroundStyle(.secondary)
                        if let device = bluetooth.deviceInfo {
                            if !device.name.isEmpty { Label(device.name, systemImage: "tag").font(.footnote) }
                            if !device.hardware.isEmpty { Label(device.hardware, systemImage: "cpu").font(.footnote) }
                            if !device.firmware.isEmpty { Label(device.firmware, systemImage: "square.stack").font(.footnote) }
                        }
                        HStack {
                            if bluetooth.isConnected {
                                Button("Scollega", role: .destructive) { bluetooth.disconnect() }
                                    .buttonStyle(.bordered)
                                Button("Richiedi lettura") { bluetooth.requestRead() }
                                    .buttonStyle(.borderedProminent).tint(Color.ecoGreen)
                            } else if bluetooth.isScanning {
                                Button("Ferma ricerca") { bluetooth.stopScan() }
                                    .buttonStyle(.bordered)
                            } else {
                                Button("Cerca dispositivi") { bluetooth.scan() }
                                    .buttonStyle(.borderedProminent).tint(Color.ecoGreen)
                            }
                        }
                    }
                }
                if !bluetooth.isConnected {
                    Label("Dispositivi", systemImage: "antenna.radiowaves.left.and.right")
                        .font(.headline)
                    if bluetooth.nearby.isEmpty {
                        HStack {
                            Label("Nessun BMS", systemImage: "antenna.radiowaves.left.and.right")
                            Spacer()
                            EcoInfoIcon(title: "Ricerca BMS", message: "Accendi il BMS e avvia la ricerca Bluetooth. Chiudi prima l'app JK ufficiale.")
                        }
                        .font(.subheadline).foregroundStyle(.secondary)
                    }
                    ForEach(bluetooth.nearby) { device in
                        Button { bluetooth.connect(device) } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "bluetooth").font(.title3)
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(device.name).font(.headline)
                                    Text("\(device.rssi) dBm · Non verificato")
                                        .font(.caption).foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .padding(14)
                            .foregroundStyle(.primary)
                            .background(Color.ecoCard, in: RoundedRectangle(cornerRadius: 14))
                        }.buttonStyle(.plain)
                    }
                }
                if let error = bluetooth.lastError {
                    Label(error, systemImage: "exclamationmark.triangle")
                        .font(.footnote).foregroundStyle(.orange)
                }
                EcoCard {
                    VStack(alignment: .leading, spacing: 9) {
                        Label("Diagnostica", systemImage: "waveform.path.ecg").font(.headline)
                        HStack { Text("BLE"); Spacer(); Text("\(bluetooth.rawCount)") }.font(.footnote)
                        HStack { Text("JK"); Spacer(); Text("\(bluetooth.frameCount)") }.font(.footnote)
                        EcoInfoIcon(title: "Dati verificati", message: "Le misure compaiono solo dopo la verifica del protocollo JK e dei controlli di coerenza.")
                    }
                }
            }.padding(16)
        }
        .background(Color.ecoBackground)
        .navigationTitle("Bluetooth JK")
    }
}

private enum EcoSetupSection: String, CaseIterable, Identifiable {
    case battery, bms, appearance, scooter, bluetooth, charging
    case odometer, bars, power, weather, music, vehicle

    var id: Self { self }

    var title: String {
        switch self {
        case .battery: "Batteria"
        case .bms: "BMS"
        case .appearance: "Aspetto"
        case .scooter: "Scooter"
        case .bluetooth: "Bluetooth JK"
        case .charging: "Ricarica"
        case .odometer: "Chilometri"
        case .bars: "Barre luminose"
        case .power: "Scala potenza"
        case .weather: "Meteo"
        case .music: "Musica"
        case .vehicle: "Veicolo"
        }
    }

    var symbol: String {
        switch self {
        case .battery: "battery.100percent"
        case .bms: "waveform.path.ecg"
        case .appearance: "circle.lefthalf.filled"
        case .scooter: "bicycle"
        case .bluetooth: "antenna.radiowaves.left.and.right"
        case .charging: "bolt.circle"
        case .odometer: "road.lanes"
        case .bars: "chart.bar.fill"
        case .power: "gauge.with.dots.needle.67percent"
        case .weather: "cloud.sun"
        case .music: "music.note"
        case .vehicle: "car.side.fill"
        }
    }
}


// MARK: - CAN 145: compact, white-icon settings
private struct CANSetupTile: View {
    let symbol: String
    let title: String
    let value: String
    var detail: String? = nil
    var connected: Bool? = nil
    var body: some View {
        VStack(spacing: 5) {
            ZStack(alignment: .bottomTrailing) {
                Image(systemName: symbol)
                    .font(.system(size: 20, weight: .semibold))
                    .symbolRenderingMode(.monochrome)
                    .foregroundStyle(Color.white)
                    .frame(width: 42, height: 42)
                    .background(Color(white: 0.19), in: RoundedRectangle(cornerRadius: 12))
                if let connected {
                    Circle().fill(connected ? Color.green : Color(white: 0.48))
                        .frame(width: 9, height: 9)
                        .overlay { Circle().strokeBorder(Color(white: 0.19), lineWidth: 1) }
                        .offset(x: 2, y: 2)
                }
            }
            Text(title).font(.caption.weight(.medium)).foregroundStyle(.secondary)
                .lineLimit(1).minimumScaleFactor(0.7)
            Text(value).font(.system(size: 19, weight: .semibold, design: .rounded))
                .monospacedDigit().lineLimit(1).minimumScaleFactor(0.65)
            if let detail {
                Text(detail).font(.caption2).foregroundStyle(.secondary)
                    .lineLimit(2).minimumScaleFactor(0.8)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 7)
        .accessibilityElement(children: .combine)
    }
}

private struct CANSetupAction: View {
    let title: String
    let symbol: String
    var prominent = false
    var body: some View {
        VStack(spacing: 5) {
            Image(systemName: symbol)
                .font(.system(size: 19, weight: .semibold))
                .symbolRenderingMode(.monochrome)
                .foregroundStyle(Color.white)
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(Color.white)
                .lineLimit(1).minimumScaleFactor(0.65)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 58)
        .background(Color(white: 0.20), in: RoundedRectangle(cornerRadius: 12))
        .overlay {
            RoundedRectangle(cornerRadius: 12).strokeBorder(Color.white.opacity(0.17), lineWidth: 1)
        }
        .contentShape(Rectangle())
    }
}

private struct CANConnectionSettings: View {
    @EnvironmentObject private var sevcon: EMTSevconReader
    var body: some View {
        Section("Connessione") {
            Picker("CAN", selection: Binding(get: { sevcon.canWiFi152 }, set: { sevcon.connectUsing152($0) })) {
                Text("Bluetooth").tag(false)
                Text("Wi-Fi").tag(true)
            }
            .pickerStyle(.segmented)
            HStack(spacing: 4) {
                CANSetupTile(symbol: sevcon.canWiFi152 ? "wifi" : "antenna.radiowaves.left.and.right", title: sevcon.canWiFi152 ? "Wi-Fi" : "Bluetooth",
                             value: sevcon.bluetoothConnected ? "OK" : "Off",
                             connected: sevcon.bluetoothConnected)
                CANSetupTile(symbol: "cpu", title: "Centralina",
                             value: sevcon.canIdentified ? "OK" : "—",
                             connected: sevcon.canIdentified)
                CANSetupTile(symbol: "lock.shield", title: "Accesso",
                             value: sevcon.accessLevel.map { "Liv. \($0)" } ?? "—",
                             connected: sevcon.accessLevel == 4 && sevcon.canIdentified)
            }
            .listRowSeparator(.hidden)
            HStack(spacing: 7) {
                Circle().fill(sevcon.telemetryActive ? Color.green : Color.secondary)
                    .frame(width: 7, height: 7)
                Text(sevcon.telemetryActive ? "Telemetria attiva" : sevcon.status)
                    .font(.footnote.weight(.medium))
                Spacer(minLength: 0)
            }
            .listRowSeparator(.hidden)
            Button {
                sevcon.toggleSession()
            } label: {
                CANSetupAction(title: sevcon.sessionButtonTitle,
                               symbol: sevcon.sessionButtonSymbol, prominent: true)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(sevcon.sessionButtonTitle)

        }
    }
}

private struct CANValueWheel: View {
    let title: String
    let unit: String
    @Binding var value: Double
    let lower: Double
    let upper: Double
    let step: Double
    @State private var expanded = false
    private var count: Int { max(0, Int(((upper - lower) / step + 0.00000001).rounded(.down))) }
    private var selection: Binding<Int> {
        Binding(get: { min(count, max(0, Int(((value - lower) / step).rounded()))) },
                set: { value = min(upper, lower + Double($0) * step) })
    }
    private func formatted(_ n: Double) -> String {
        String(format: step < 0.1 ? "%.3f %@" : (step < 1 ? "%.1f %@" : "%.0f %@"), n, unit)
    }
    var body: some View {
        DisclosureGroup(isExpanded: $expanded) {
            Picker(title, selection: selection) {
                ForEach(0...count, id: \.self) { i in
                    Text(formatted(lower + Double(i) * step)).tag(i)
                }
            }.pickerStyle(.wheel).frame(height: 130).clipped()
        } label: {
            HStack { Text(title); Spacer(); Text(formatted(value)).monospacedDigit().foregroundStyle(.secondary) }
        }
    }
}

private struct CANBatteryEstimateSettings: View {
    @EnvironmentObject private var sevcon: EMTSevconReader
    @State private var usable = 45.0
    @State private var volts = 60.0
    @State private var chemistry = "Non definita"
    @State private var series = 0.0
    @State private var reserve = 10.0
    @State private var manualPercent = 80.0
    @State private var showPartial = false
    @State private var showBatteryParameters = false
    @State private var confirmSync = false
    @State private var targetPercent = 100.0
    @State private var saved = false
    private var estimate: EMTBatteryEstimate { sevcon.batteryEstimate }
    var body: some View {
        Section("Batteria · stima") {
            HStack(spacing: 4) {
                CANSetupTile(symbol: "battery.100percent", title: "Carica",
                             value: estimate.soc.map { String(format: "~%.0f%%", $0 * 100) } ?? "—%")
                CANSetupTile(symbol: "road.lanes", title: "Autonomia",
                             value: estimate.remainingKm.map { String(format: "~%.0f km", $0) } ?? "— km")
                CANSetupTile(symbol: "bolt", title: "Consumo",
                             value: estimate.learnedWhPerKm.map { String(format: "%.0f", $0) } ?? "—",
                             detail: "Wh/km")
            }
            .listRowSeparator(.hidden)
            if let soc = estimate.soc {
                ProgressView(value: soc).tint(.primary)
            } else {
                Text(estimate.effectiveSeriesCells == nil ? "Imposta chimica e celle in serie del pacco." : "In attesa della prima tensione CAN valida.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
            if estimate.possibleCharge || estimate.uncertainCoverage {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle")
                        .symbolRenderingMode(.monochrome).foregroundStyle(Color.white)
                        .padding(6).background(Color(white: 0.19), in: RoundedRectangle(cornerRadius: 7))
                    Text(estimate.possibleCharge ? "Possibile ricarica fuori monitoraggio." : (estimate.provisionalSOC == true ? "Stima indicativa da tensione e corrente; affinamento in corso." : "Stima da verificare: dati mancanti."))
                        .font(.footnote).foregroundStyle(.orange)
                }
            }
            HStack(spacing: 8) {
                Button { targetPercent = 100; confirmSync = true } label: {
                    CANSetupAction(title: "Pieno", symbol: "battery.100percent", prominent: true)
                }.buttonStyle(.plain)
                Button {
                    if !showPartial { manualPercent = (estimate.soc ?? 0.8) * 100 }
                    showPartial.toggle()
                } label: {
                    CANSetupAction(title: "Sincronizza %", symbol: "slider.horizontal.3")
                }.buttonStyle(.plain)
                Button {
                    if sevcon.autoEstimateRunning { sevcon.cancelAutomaticSOC() }
                    else { sevcon.startAutomaticSOC() }
                } label: {
                    CANSetupAction(title: sevcon.autoEstimateRunning ? "Annulla" : "Stima auto",
                                   symbol: sevcon.autoEstimateRunning ? "stop.circle" : "wand.and.stars")
                }.buttonStyle(.plain)
                    .accessibilityLabel(sevcon.autoEstimateRunning ? "Annulla stima" : "Stima automatica")
            }
            .listRowSeparator(.hidden)
            if sevcon.autoEstimateRunning {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Affinamento della stima").font(.subheadline.weight(.semibold))
                        Spacer()
                        Text("\(sevcon.autoEstimateSeconds) s").monospacedDigit().font(.headline)
                    }
                    ProgressView(value: Double(60 - sevcon.autoEstimateSeconds), total: 60)
                        .tint(Color.white)
                    Text(sevcon.autoEstimateMessage).font(.caption).foregroundStyle(.secondary)
                }
                .accessibilityElement(children: .combine)
            } else if !sevcon.autoEstimateMessage.isEmpty {
                Text(sevcon.autoEstimateMessage).font(.footnote).foregroundStyle(.secondary)
            }
            if showPartial {
                HStack {
                    Slider(value: $manualPercent, in: 0...100, step: 1)
                    Text(String(format: "%.0f%%", manualPercent)).monospacedDigit()
                }
                Button("Sincronizza carica parziale") { targetPercent = manualPercent; confirmSync = true }
            }
        }
        Section("Avanzate") {
            DisclosureGroup(isExpanded: $showBatteryParameters) {
                CANValueWheel(title: "Capacità batteria", unit: "Ah", value: $usable, lower: 1, upper: 500, step: 1)
                CANValueWheel(title: "Tensione nominale", unit: "V", value: $volts, lower: 12, upper: 120, step: 0.1)
                Picker("Chimica", selection: $chemistry) {
                    ForEach(["Non definita", "LiFePO4", "Li-ion NMC/NCA", "Piombo", "Altro"], id: \.self) { Text($0) }
                }
                CANValueWheel(title: "Celle in serie (0 = auto)", unit: "S", value: $series, lower: 0, upper: 60, step: 1)
                if series == 0 { Text("Celle stimate: " + (estimate.effectiveSeriesCells.map { String($0) } ?? "—") + " · verifica il numero reale.").font(.caption).foregroundStyle(.secondary) }
                CANValueWheel(title: "Riserva autonomia", unit: "%", value: $reserve, lower: 0, upper: 30, step: 1)
                Button {
                    sevcon.configureBattery(nominal: usable == estimate.usableAh ? estimate.nominalAh : usable,
                        usable: usable, volts: volts, chemistry: chemistry,
                        consumption: estimate.initialWhPerKm, reserve: reserve, series: series > 0 ? Int(series) : nil)
                    saved = true
                } label: {
                    CANSetupAction(title: "Salva", symbol: "checkmark")
                }.buttonStyle(.plain)
                if saved { Text("Salvato").font(.caption).foregroundStyle(.secondary) }
                Text("La stima parte da sola con dati CAN validi. Pieno e sincronizzazione sono facoltativi e migliorano la precisione; conferma il numero reale di celle.")
                    .font(.caption).foregroundStyle(.secondary)
            } label: {
                Label {
                    Text("Parametri batteria")
                } icon: {
                    Image(systemName: "battery.100percent").symbolRenderingMode(.monochrome)
                        .foregroundStyle(Color.white).padding(7)
                        .background(Color(white: 0.19), in: RoundedRectangle(cornerRadius: 8))
                }
            }
            CANDiagnosticSettings()
        }
        .onAppear {
            usable = estimate.usableAh; volts = estimate.nominalV
            chemistry = estimate.chemistry; reserve = estimate.reservePercent; series = Double(estimate.seriesCells ?? 0)
        }
        .onChange(of: usable) { _, _ in saved = false }
        .onChange(of: volts) { _, _ in saved = false }
        .onChange(of: chemistry) { _, _ in saved = false }
        .onChange(of: series) { _, _ in saved = false }
        .onChange(of: reserve) { _, _ in saved = false }
        .confirmationDialog("Confermi la carica effettiva?", isPresented: $confirmSync, titleVisibility: .visible) {
            Button(String(format: "Imposta %.0f%%", targetPercent)) {
                sevcon.synchronizeBattery(percent: targetPercent)
                showPartial = false
            }
            Button("Annulla", role: .cancel) {}
        } message: {
            Text("Imposta soltanto la stima locale; non modifica la centralina.")
        }
    }
}

private struct CANDiagnosticSettings: View {
    @EnvironmentObject private var sevcon: EMTSevconReader
    @EnvironmentObject private var gps: GPSRideManager
    @AppStorage("ecojumbo.can.circumference") private var canCircumference: Double = 0.4862 * Double.pi
    @State private var showDiagnostics = false
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]
    var body: some View {
        DisclosureGroup(isExpanded: $showDiagnostics) {
            Text(sevcon.status).font(.footnote)
            Text(sevcon.authenticationStatus).font(.caption).foregroundStyle(.secondary)
            CANValueWheel(title: "Circonferenza ruota", unit: "m", value: $canCircumference, lower: 0.5, upper: 3.5, step: 0.005)
            LazyVGrid(columns: columns, spacing: 10) {
                CANSetupTile(symbol: "location", title: "GPS",
                             value: gps.currentSpeed(at: Date()).map { String(format: "%.1f km/h", $0) } ?? "—")
                CANSetupTile(symbol: "speedometer", title: "Velocità CAN",
                             value: sevcon.speed(circumference: canCircumference).map { String(format: "~%.1f km/h", $0) } ?? "—")
                CANSetupTile(symbol: "bolt", title: "Corrente",
                             value: sevcon.current.map { String(format: "~%+.1f A", $0) } ?? "—")
                CANSetupTile(symbol: "gauge.with.dots.needle.67percent", title: "Potenza",
                             value: sevcon.watts.map { String(format: "~%+.2f kW", $0 / 1000) } ?? "—")
                CANSetupTile(symbol: "arrow.up.right", title: "Erogata",
                             value: String(format: "%.3f kWh", sevcon.consumedKWh))
                CANSetupTile(symbol: "arrow.down.left", title: "Recuperata",
                             value: String(format: "%.3f kWh", sevcon.recoveredKWh))
                CANSetupTile(symbol: "arrow.up", title: "Picco ass.",
                             value: String(format: "%.1f A", sevcon.peakDraw))
                CANSetupTile(symbol: "arrow.down", title: "Picco rec.",
                             value: String(format: "%.1f A", sevcon.peakRegen))
            }
            Text("Valori CAN stimati e da calibrare; non usare come strumento di sicurezza. L'autenticazione è automatica, senza scritture di configurazione.")
                .font(.caption).foregroundStyle(.secondary)
        } label: {
            Label {
                Text("Diagnostica CAN")
            } icon: {
                Image(systemName: "waveform.path.ecg").symbolRenderingMode(.monochrome)
                    .foregroundStyle(Color.white).padding(7)
                    .background(Color(white: 0.19), in: RoundedRectangle(cornerRadius: 8))
            }
        }
    }
}

struct EcoSettingsView: View {
    @EnvironmentObject private var sevcon: EMTSevconReader
    @AppStorage("ecojumbo.can.circumference") private var canCircumference: Double = 0.4862 * Double.pi
    @AppStorage("ecojumbo.can.useGPS") private var canUseGPS = false
    @EnvironmentObject private var gps: GPSRideManager
    @EnvironmentObject private var bluetooth: JKBluetoothManager
    @EnvironmentObject private var powerMotion: EcoPowerMotionManager
    @StateObject private var music = EcoMusicManager.shared
    @State private var activeSection: EcoSetupSection?
    @State private var odometerText = ""
    @State private var odometerStatus: String?
    @State private var fullRangeText = ""
    @State private var fullRangeStatus: String?
    @State private var kmSinceFullText = ""
    @State private var kmSinceFullStatus: String?
    @FocusState private var odometerFieldFocused: Bool
    @FocusState private var distanceFieldFocused: Bool
    @AppStorage("ecojumbo.cellCount") private var cellCount = 20
    @AppStorage("ecojumbo.capacity") private var capacity = 206
    @AppStorage("ecojumbo.chargeAlert") private var chargeAlert = 80
    @AppStorage("ecojumbo.frameFormat") private var rawFormat = JKFrameFormat.automatic.rawValue
    @AppStorage("ecojumbo.bars.averagePowerMaxKW") private var averagePowerMaxKW = 5.0
    @AppStorage("ecojumbo.bars.vehicleSpeedMaxKmh") private var vehicleSpeedMaxKmh = 120.0
    @AppStorage("ecojumbo.bars.speedColorThresholdKmh") private var speedColorThresholdKmh = 80.0
    @AppStorage("ecojumbo.bars.speedLimitColorEnabled") private var speedLimitColorEnabled = true
    @AppStorage("ecojumbo.power.source") private var powerSource = EcoPowerSource.inertia.rawValue
    @AppStorage("ecojumbo.vehicle.mode") private var vehicleMode = EcoVehicleMode.bms.rawValue
    @AppStorage("ecojumbo.vehicle.fullRangeKm") private var fullRangeKm = 0.0
    @AppStorage("ecojumbo.vehicle.averageSpeedScaleKmh") private var averageSpeedScaleKmh = 130.0
    @AppStorage("ecojumbo.power.motionSensitivity") private var motionSensitivity = 0.5
    @AppStorage("ecojumbo.power.motionAxis") private var motionAxis = "z"
    @AppStorage("ecojumbo.power.reverseMotion") private var reverseMotion = false
    @AppStorage("ecojumbo.appearanceMode") private var appearanceMode = EcoAppearanceMode.dark.rawValue
    @AppStorage("ecojumbo.theme") private var themeName = CockpitTheme.copper.rawValue
    @AppStorage("ecojumbo.themeRevision") private var themeRevision = 0

    private var visibleSections: [EcoSetupSection] {
        guard vehicleMode == EcoVehicleMode.universal.rawValue else {
            return EcoSetupSection.allCases
        }
        // Non presentare configurazioni di celle/ricarica/JK quando il
        // cockpit usa solo iPhone: i dati BMS restano salvati per il ritorno.
        return EcoSetupSection.allCases.filter {
            ![.battery, .bms, .scooter, .bluetooth, .charging].contains($0)
        }
    }

    private var setupIconColor: Color {
        _ = themeRevision // aggiornamento anche quando si risalva lo slot già attivo
        return (CockpitTheme(rawValue: themeName) ?? .copper).accent
    }

    var body: some View {
        GeometryReader { area in
            let landscape = area.size.width > area.size.height
            let tileHeight = landscape
                ? max(54, min(78, area.size.height * 0.25))
                : max(80, min(118, area.size.height * 0.14))
            VStack(spacing: 0) {
                ScrollView {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(minimum: 0), spacing: 10), count: 3),
                          spacing: 10) {
                    ForEach(visibleSections) { section in
                        Button {
                            if section == .vehicle {
                                fullRangeText = fullRangeKm >= 10 ? String(format: "%.0f", fullRangeKm) : ""
                                kmSinceFullText = gps.universalHasFull
                                    ? String(format: "%.1f", gps.universalKmSinceFull) : ""
                                fullRangeStatus = nil
                                kmSinceFullStatus = nil
                            }
                            activeSection = section
                        } label: {
                            VStack(spacing: landscape ? 4 : 8) {
                                Image(systemName: section.symbol)
                                    .font(.system(size: landscape ? 20 : 27, weight: .regular))
                                    .foregroundStyle(setupIconColor)
                                Text(section.title)
                                    .font(landscape ? .caption2 : .footnote)
                                    .foregroundStyle(.primary)
                                    .lineLimit(2)
                                    .minimumScaleFactor(0.75)
                                    .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: tileHeight)
                            .background(Color.ecoCard, in: RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Apri \(section.title)")
                    }
                }
                    .padding(.horizontal, landscape ? 16 : 18)
                    .padding(.vertical, landscape ? 8 : 16)
                }
                .scrollIndicators(.hidden)

                // Numero versione fuori dalla griglia, sempre in fondo sopra il dock.
                Text("Ecojumbo \(EcojumboBuildStamp.display) · build \(EcojumboBuildStamp.buildNumber)")
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.bottom, landscape ? 5 : 9)
                    .accessibilityLabel("Versione Ecojumbo \(EcojumboBuildStamp.display), build \(EcojumboBuildStamp.buildNumber)")
            }
            .background(Color.ecoBackground)
        }
        .navigationTitle("Impostazioni")
        .sheet(item: $activeSection) { section in
            setupSheet(for: section)
                .presentationDragIndicator(.visible)
        }
        .onAppear {
            bluetooth.applyFormat(JKFrameFormat(rawValue: rawFormat) ?? .automatic, cells: cellCount)
            odometerText = gps.hasOdometer ? String(format: "%.1f", gps.totalKm) : ""
            fullRangeText = fullRangeKm >= 10 ? String(format: "%.0f", fullRangeKm) : ""
            kmSinceFullText = gps.universalHasFull ? String(format: "%.1f", gps.universalKmSinceFull) : ""
            powerSource = vehicleMode == EcoVehicleMode.universal.rawValue
                ? EcoPowerSource.inertia.rawValue : EcoPowerSource.bms.rawValue
            speedColorThresholdKmh = min(max(10, speedColorThresholdKmh), vehicleSpeedMaxKmh)
        }
        .onChange(of: vehicleMode) { _, mode in
            powerSource = mode == EcoVehicleMode.universal.rawValue
                ? EcoPowerSource.inertia.rawValue : EcoPowerSource.bms.rawValue
        }
        .onChange(of: vehicleSpeedMaxKmh) { _, newMax in
            speedColorThresholdKmh = min(speedColorThresholdKmh, newMax)
        }
    }

    // I controlli esistenti restano invariati nei rispettivi fogli modali.
    @ViewBuilder private func setupSheet(for section: EcoSetupSection) -> some View {
        NavigationStack {
            Group {
                switch section {
                case .battery:
                    GeometryReader { space in
                        CellsView(portrait: space.size.height > space.size.width)
                    }
                case .bms:
                    BluetoothView()
                default:
                    Form {
                        setupFields(for: section)
                    }
                    .scrollContentBackground(.hidden)
                    .background(Color.ecoBackground)
                }
            }
            .navigationTitle(section.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Chiudi") { activeSection = nil }
                }
                // Il tastierino decimale iOS non offre il tasto Invio in landscape.
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Conferma e salva") {
                        if section == .vehicle {
                            if distanceFieldFocused { saveKmSinceFull() }
                            else { saveFullRange() }
                        } else if section == .odometer { saveOdometer() }
                    }
                        .fontWeight(.semibold)
                }
            }
        }
    }

    @ViewBuilder private func setupFields(for section: EcoSetupSection) -> some View {
        switch section {
        case .battery, .bms:
            EmptyView()
        case .vehicle:
            Section("Tipo di cockpit") {
                Picker("Modalità veicolo", selection: $vehicleMode) {
                    Text("BMS")
                        .tag(EcoVehicleMode.bms.rawValue)
                    Text("Universale")
                        .tag(EcoVehicleMode.universal.rawValue)
                    Text("CAN").tag(EcoVehicleMode.sevcon.rawValue)
                }
                .pickerStyle(.segmented)
                EcoInfoIcon(title: "Modalità", message:
                    "BMS: letture elettriche JK reali e segnale di potenza del BMS, se disponibile. " +
                    "Universale: GPS e sensori inerziali iPhone, senza letture elettriche. " +
                    "Le impostazioni restano salvate quando cambi modalità.")
            }
            if vehicleMode == EcoVehicleMode.sevcon.rawValue {
                CANConnectionSettings()
                CANBatteryEstimateSettings()
            }
            if vehicleMode == EcoVehicleMode.universal.rawValue {
                Section("Carburante stimato") {
                    HStack {
                        TextField("Autonomia con un pieno", text: $fullRangeText)
                            .keyboardType(.decimalPad)
                            .submitLabel(.done)
                            .onSubmit(saveFullRange)
                        Text("km").foregroundStyle(.secondary)
                        Button("Salva", action: saveFullRange)
                            .buttonStyle(.borderedProminent)
                    }
                    LabeledContent("Autonomia configurata",
                        value: fullRangeKm >= 10 ? String(format: "%.0f km", fullRangeKm) : "—")
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Distanza dal pieno")
                        HStack {
                            TextField("Km percorsi", text: $kmSinceFullText)
                                .keyboardType(.decimalPad)
                                .submitLabel(.done)
                                .focused($distanceFieldFocused)
                                .onSubmit(saveKmSinceFull)
                                .accessibilityLabel("Chilometri percorsi dall'ultimo pieno")
                            Text("km").foregroundStyle(.secondary)
                            Button("Salva", action: saveKmSinceFull)
                                .buttonStyle(.borderedProminent)
                                .accessibilityLabel("Salva distanza dal pieno")
                        }
                    }
                    if let fullRangeStatus {
                        Text(fullRangeStatus).font(.caption).foregroundStyle(.secondary)
                    }
                    if let kmSinceFullStatus {
                        Text(kmSinceFullStatus).font(.caption).foregroundStyle(.secondary)
                    }
                    EcoInfoIcon(title: "Stima, non sensore carburante", message:
                        "Inserisci l'autonomia con un pieno. Puoi impostare i km già percorsi " +
                        "dall'ultimo rifornimento, oppure premere Pieno nel cockpit dopo un pieno vero. " +
                        "I prossimi km GPS registrati si sommano alla distanza manuale; " +
                        "viaggi ad app chiusa, consumi variabili e rifornimenti parziali non sono rilevati.")
                }
                Section("Velocità media") {
                    Stepper("Fondoscala: \(Int(averageSpeedScaleKmh)) km/h",
                        value: $averageSpeedScaleKmh, in: 30...240, step: 10)
                    EcoInfoIcon(title: "Media viaggio GPS", message:
                        "Distanza del TRIP divisa per il tempo di movimento GPS registrato. " +
                        "Senza dati sufficienti appare un trattino. La barra è solo indicativa.")
                }
            }
        case .appearance:
            Section("Aspetto dell'app") {
                Picker("Modalità schermo", selection: $appearanceMode) {
                    ForEach(EcoAppearanceMode.allCases) { mode in
                        Text(mode.rawValue).tag(mode.rawValue)
                    }
                }
                .pickerStyle(.segmented)
                EcoInfoIcon(title: "Aspetto", message: "Automatico segue l'aspetto del dispositivo, anche il cambio giorno/notte. Vale per Home, pagine e Apple Maps.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        case .music:
            Section("Apple Music") {
                EcoInfoIcon(title: "Musica", message: "Apple Music è l'unico servizio musicale. In Telemetria e Mappa i comandi Musica sostituiscono i pulsanti standard. GPS e tachimetro restano attivi.")
                    .font(.footnote).foregroundStyle(.secondary)
                Button("Autorizza Apple Music") { music.requestAppleAccess() }
                EcoInfoIcon(title: "Apple Music", message: "La ricerca usa MusicKit e riproduce i brani in Ecojumbo. Sono necessari autorizzazione iOS, abbonamento al catalogo e servizio MusicKit abilitato.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        case .scooter:
            Section("Il mio Ecojumbo") {
                LabeledContent("Batteria", value: "EVE LF206 · LiFePO4")
                Stepper("Celle in serie: \(cellCount)", value: $cellCount, in: 1...24)
                Stepper("Capacità nominale: \(capacity) Ah", value: $capacity, in: 20...500, step: 1)
                LabeledContent("Pacco teorico", value: "\(cellCount)S1P")
                EcoInfoIcon(title: "Scooter", message: "Sono dati di progetto e non modificano la configurazione del BMS.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        case .bluetooth:
            Section("Bluetooth JK") {
                Picker("Formato frame", selection: $rawFormat) {
                    ForEach(JKFrameFormat.allCases) { variant in
                        Text(variant.rawValue).tag(variant.rawValue)
                    }
                }
                EcoInfoIcon(title: "Protocollo JK", message: "JK02 24S/32S indica il formato dei pacchetti, non il numero di celle. La compatibilità dipende dal firmware reale.")
                    .font(.footnote).foregroundStyle(.secondary)
                Button("Applica formato di lettura") {
                    bluetooth.applyFormat(JKFrameFormat(rawValue: rawFormat) ?? .automatic, cells: cellCount)
                }
            }
        case .charging:
            Section("Ricarica") {
                Stepper("Avviso: \(chargeAlert)%", value: $chargeAlert, in: 50...100, step: 5)
                EcoInfoIcon(title: "Avviso ricarica", message: "È solo un avviso visivo con app aperta e dati BMS/SOC disponibili: non interrompe la carica.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        case .odometer:
            Section(vehicleMode == EcoVehicleMode.universal.rawValue
                    ? "Chilometri totali veicolo" : "Chilometri totali dello scooter") {
                EcoInfoIcon(title: "Contachilometri", message: "Inserisci il chilometraggio originale. Ecojumbo aggiunge poi i km GPS senza azzerare il totale.")
                    .font(.footnote).foregroundStyle(.secondary)
                HStack {
                    TextField("Chilometri attuali", text: $odometerText)
                        .keyboardType(.decimalPad)
                        .focused($odometerFieldFocused)
                        .submitLabel(.done)
                        .onSubmit(saveOdometer)
                    Text("km").foregroundStyle(.secondary)
                    Button("Salva", action: saveOdometer)
                    .buttonStyle(.borderedProminent)
                    .tint(Color.ecoGreen)
                }
                if let odometerStatus { Text(odometerStatus).font(.caption).foregroundStyle(.secondary) }
            }
        case .bars:
            Section("Scale delle barre luminose") {
                EcoInfoIcon(title: "Barre luminose", message: "Le scale sono grafiche, non limitano la velocità. Il tachimetro legge la velocità GPS reale.")
                    .font(.footnote).foregroundStyle(.secondary)
                if vehicleMode == EcoVehicleMode.universal.rawValue {
                    LabeledContent("Carburante", value: "0–100% stimato")
                    LabeledContent("Velocità media GPS", value: "0–\(Int(averageSpeedScaleKmh)) km/h")
                } else {
                    LabeledContent("SOC", value: "0–100%")
                    LabeledContent("Tensione 20S", value: "50–73 V")
                    Stepper("Potenza istantanea: 0–\(Int(averagePowerMaxKW)) kW",
                            value: $averagePowerMaxKW, in: 1...20, step: 1)
                }
                Stepper("Velocità massima veicolo: \(Int(vehicleSpeedMaxKmh)) km/h",
                        value: $vehicleSpeedMaxKmh, in: 30...240, step: 5)
                Toggle("Colore speciale oltre il limite", isOn: $speedLimitColorEnabled)
                Stepper("Cambio colore da: \(Int(speedColorThresholdKmh)) km/h",
                        value: $speedColorThresholdKmh,
                        in: 10...vehicleSpeedMaxKmh, step: 5)
                    .disabled(!speedLimitColorEnabled)
                EcoInfoIcon(title: "Limite velocità",
                    message: speedLimitColorEnabled
                        ? "Al limite prevale il colore scelto nel tema. È un avviso grafico, non un limitatore."
                        : "Avviso limite spento. Il LED segue i sensori inerziali o i watt BMS reali.")
            }
        case .power:
            Section("Sorgente automatica") {
                LabeledContent("Controllo",
                    value: vehicleMode == EcoVehicleMode.universal.rawValue ? "Inerzia" : "BMS")
                EcoInfoIcon(title: "Sorgente", message:
                    "La sorgente è determinata dalla modalità Veicolo. " +
                    "In Universale l'inerzia non misura watt; in BMS i watt si mostrano " +
                    "solo con campioni JK recenti, con fallback visivo all'inerzia.")
                HStack {
                    Label(vehicleMode == EcoVehicleMode.bms.rawValue ? "BMS" : "Sensori",
                          systemImage: vehicleMode == EcoVehicleMode.bms.rawValue
                            ? "battery.100percent" : "gyroscope")
                    Spacer()
                    Text(vehicleMode == EcoVehicleMode.bms.rawValue
                         && bluetooth.isConnected
                         && bluetooth.snapshot.map({ abs($0.date.timeIntervalSinceNow) < 10 }) == true
                         ? "Connesso" : (powerMotion.available ? "Inerzia" : "Non disponibile"))
                        .font(.caption).foregroundStyle(.secondary)
                }
                EcoInfoIcon(title: "Scala potenza",
                    message: "In modalità BMS i colori seguono ingresso/uscita dell'energia misurata; senza un BMS recente si usa l'inerzia. In Universale azzurro indica decelerazione e arancione accelerazione. I sensori non misurano watt.")
            }
            Section("Sensori inerziali") {
                HStack(spacing: 12) {
                    Image(systemName: "gyroscope")
                        .foregroundStyle(.secondary)
                    Slider(value: $motionSensitivity, in: 0...1, step: 0.01)
                        .accessibilityLabel("Sensibilità inerziale")
                    Text("\(Int((motionSensitivity * 100).rounded()))%")
                        .font(.caption.monospacedDigit()).frame(width: 44)
                }
                Picker("Asse iPhone", selection: $motionAxis) {
                    Text("Z").tag("z")
                    Text("X").tag("x")
                    Text("Y").tag("y")
                }
                .pickerStyle(.segmented)
                Toggle("Inverti direzione", isOn: $reverseMotion)
                EcoInfoIcon(title: "Orientamento iPhone",
                    message: "Fissa il telefono al supporto: Z è l'asse perpendicolare allo schermo, X/Y sono assi laterali. Se accelerazione e frenata hanno colori invertiti, usa Inverti. I sensori rilevano movimento, non watt o frenata rigenerativa.")
            }
        case .weather:
            Section("Temperatura esterna") {
                EcoInfoIcon(title: "Meteo", message: "Temperatura stimata a 2 m dal suolo, non misurata dall'iPhone. Richiede GPS e Internet; aggiornamento massimo ogni 15 minuti.")
                    .font(.footnote).foregroundStyle(.secondary)
                Label {
                    Link("Open-Meteo", destination: URL(string: "https://open-meteo.com")!)
                } icon: {
                    Image(systemName: "cloud.sun")
                }
                Label {
                    Link("CC BY 4.0", destination: URL(string: "https://creativecommons.org/licenses/by/4.0/")!)
                } icon: {
                    Image(systemName: "doc.text")
                }
            }
        }
    }

    private func saveFullRange() {
        let normalized = fullRangeText.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: ",", with: ".")
        guard let kilometers = Double(normalized), kilometers.isFinite,
              (10...2500).contains(kilometers) else {
            fullRangeStatus = "Inserisci un'autonomia valida da 10 a 2500 km."
            return
        }
        fullRangeKm = kilometers
        fullRangeText = String(format: "%.0f", kilometers)
        fullRangeStatus = "Autonomia salvata. Per iniziare la stima premi Pieno nel cockpit."
    }

    private func saveKmSinceFull() {
        let normalized = kmSinceFullText.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: ",", with: ".")
        guard let kilometers = Double(normalized), kilometers.isFinite,
              (0...1_000_000).contains(kilometers) else {
            kmSinceFullStatus = "Inserisci una distanza valida da 0 a 1.000.000 km."
            return
        }
        guard gps.setUniversalKmSinceFull(kilometers) else {
            kmSinceFullStatus = "Seleziona Universale e salva prima l'autonomia con un pieno."
            return
        }
        kmSinceFullText = String(format: "%.1f", gps.universalKmSinceFull)
        kmSinceFullStatus = "Distanza salvata. Il GPS sommerà i prossimi km percorsi."
        distanceFieldFocused = false
    }

    private func saveOdometer() {
        let normalized = odometerText.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: ",", with: ".")
        guard let number = Double(normalized), number.isFinite,
              (0...9_999_999).contains(number) else {
            odometerStatus = "Inserisci un numero di chilometri valido."
            return
        }
        gps.setOdometer(number)
        odometerText = String(format: "%.1f", gps.totalKm)
        odometerStatus = "Chilometraggio aggiornato sul telefono."
        odometerFieldFocused = false
    }
}


// Il numero mostrato in Impostazioni deriva dai dati effettivi della build iOS.
// Esempio: versione App Store 1.0 e build 3 -> "1.03".
private enum EcojumboBuildStamp {
    static var buildNumber: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "—"
    }
    static var display: String {
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
        let buildString = buildNumber
        guard let build = Int(buildString), build >= 0 else {
            return "\(version) (\(buildString))"
        }
        return "\(version).\(String(format: "%02d", build))"
    }
}
