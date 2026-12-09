import SwiftUI
import CoreMotion
import MapKit
import Combine
import UIKit
import Darwin


// EJ 1.24 — temperatura esterna da dati meteo, NON dal telefono.
// Open-Meteo: temperatura a 2 metri; inviamo soltanto coordinate arrotondate
// a 0,01 gradi (~1 km), con cache di 15 minuti e fonte attribuita.
@MainActor
final class EcoOutsideWeather: ObservableObject {
    static let shared = EcoOutsideWeather()

    @Published private(set) var temperatureC: Double?
    @Published private(set) var updatedAt: Date?

    private var lastRequestAt: Date?
    private var lastRequestedPosition: CLLocation?
    private var isLoading = false

    private struct WeatherReply: Decodable {
        struct Current: Decodable {
            let temperature_2m: Double
        }
        let current: Current
    }

    private init() {}

    func refreshIfNeeded(at coordinate: CLLocationCoordinate2D?) {
        guard let coordinate, CLLocationCoordinate2DIsValid(coordinate) else { return }
        guard !isLoading else { return }
        let date = Date()
        let approximate = CLLocation(latitude: (coordinate.latitude * 100).rounded() / 100,
                                     longitude: (coordinate.longitude * 100).rounded() / 100)
        if let lastRequestAt, let lastRequestedPosition,
           date.timeIntervalSince(lastRequestAt) < (temperatureC == nil ? 60 : 15 * 60),
           approximate.distance(from: lastRequestedPosition) < 5_000 { return }

        isLoading = true
        lastRequestAt = date
        lastRequestedPosition = approximate
        Task { await fetchTemperature(latitude: approximate.coordinate.latitude,
                                      longitude: approximate.coordinate.longitude) }
    }

    private func fetchTemperature(latitude: Double, longitude: Double) async {
        defer { isLoading = false }
        var url = URLComponents(string: "https://api.open-meteo.com/v1/forecast")
        url?.queryItems = [
            URLQueryItem(name: "latitude", value: String(latitude)),
            URLQueryItem(name: "longitude", value: String(longitude)),
            URLQueryItem(name: "current", value: "temperature_2m"),
            URLQueryItem(name: "temperature_unit", value: "celsius"),
            URLQueryItem(name: "forecast_days", value: "1")
        ]
        guard let endpoint = url?.url else { return }
        do {
            let (data, response) = try await URLSession.shared.data(from: endpoint)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else { return }
            let result = try JSONDecoder().decode(WeatherReply.self, from: data)
            guard result.current.temperature_2m.isFinite,
                  (-90...65).contains(result.current.temperature_2m) else { return }
            temperatureC = result.current.temperature_2m
            updatedAt = Date()
        } catch {
            // Niente temperature ipotetiche in caso di errore o mancanza di rete.
        }
    }
}

@MainActor
private struct EcoOutsideTemperature: View {
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var gps: GPSRideManager
    @StateObject private var weather = EcoOutsideWeather.shared
    let now: Date
    var plain: Bool = false

    private var currentTemperature: Double? {
        guard let updatedAt = weather.updatedAt,
              now.timeIntervalSince(updatedAt) >= 0,
              now.timeIntervalSince(updatedAt) < 60 * 60 else { return nil }
        return weather.temperatureC
    }

    var body: some View {
        HStack(spacing: 4) {
            Text(currentTemperature.map { String(format: "%.0f°C", $0) } ?? "—°C")
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.68)
                .foregroundStyle(colorScheme == .light ? Color(white: 0.14) : .white)
        }
        // In cockpit GPS 30 pt (2× rispetto a 15 pt del vecchio label).
        // Il termometro delle altre schermate resta invariato.
        .font(.system(size: plain ? 30 : 15, weight: .semibold))
        .padding(.horizontal, plain ? 0 : 5)
        .padding(.vertical, plain ? 0 : 3)
        .background {
            if !plain {
                RoundedRectangle(cornerRadius: 7, style: .continuous)
                    .fill(colorScheme == .light
                          ? Color.white.opacity(0.85) : Color.black.opacity(0.58))
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(currentTemperature.map {
            "Temperatura esterna: \(Int($0.rounded())) gradi Celsius."
        } ?? "Temperatura esterna non disponibile. Serve GPS e connessione Internet.")
        .onAppear {
            weather.refreshIfNeeded(at: gps.currentCoordinate(at: now))
        }
        .onReceive(gps.$lastGPSCoordinate) { coordinate in
            // Usa direttamente il fix valido emesso: il timestamp interno GPS
            // potrebbe non essere ancora aggiornato alla prima emissione.
            weather.refreshIfNeeded(at: coordinate)
        }
        .onChange(of: now) { _, newDate in
            // Riprova quando Internet torna disponibile, senza richieste continue.
            weather.refreshIfNeeded(at: gps.currentCoordinate(at: newDate))
        }
    }
}

// EJ 1.19 — raccordi top/down bar a raggio identico; schede sinistre speculari.
// Geometry, rings, numerals and panels are real SwiftUI controls (no reference bitmap as UI).
// Misure esclusivamente da Core Location / JK BLE, senza campioni sintetici.
enum CockpitTheme: String, CaseIterable, Identifiable {
    // I sei colori storici restano compatibili; Audi è un nuovo preset di fabbrica.
    // I tre slot sono i soli preset persistenti visibili in Kit colori.
    case copper = "Rame"
    case glacier = "Ghiaccio"
    case green = "Verde"
    case aquamarine = "Acquamarina"
    case brown = "Marrone"
    case racing = "Racing"
    case audi = "Audi"
    case slot1 = "Slot 1"
    case slot2 = "Slot 2"
    case slot3 = "Slot 3"

    var id: String { rawValue }
    // Gli identificatori di archiviazione storici restano invariati:
    // i vecchi temi Rame/Ghiaccio/etc. rimangono leggibili.
    var automotiveBrand: String? {
        switch self {
        case .copper: return "BMW"
        case .glacier: return "Ferrari"
        case .green: return "Mercedes"
        case .aquamarine: return "Alfa Romeo"
        case .brown: return "Lamborghini"
        case .racing: return "Cupra"
        case .audi: return "Audi"
        case .slot1, .slot2, .slot3: return nil
        }
    }
    var displayName: String { automotiveBrand ?? rawValue }
    var brandLogoAssetName: String? {
        switch self {
        case .copper: return "AutoBMW"
        case .glacier: return "AutoFerrari"
        case .green: return "AutoMercedes"
        case .aquamarine: return "AutoAlfaRomeo"
        case .brown: return "AutoLamborghini"
        case .racing: return "AutoCupra"
        case .audi: return "AutoAudi"
        case .slot1, .slot2, .slot3: return nil
        }
    }
    var slotIndex: Int? {
        switch self {
        case .slot1: 1
        case .slot2: 2
        case .slot3: 3
        default: nil
        }
    }

    // Tutti i kit di fabbrica devono risolvere la palette COMPLETA:
    // in particolare Ferrari/Cupra mantengono i 23 colori, Day/Night,
    // 23 glow, sfumature, anello interno e grafico DISL dei JSON utente.
    // Prima venivano usati solo per alcuni colori, lasciando fallback generici.
    private var savedPalette: EcoThemePalette? {
        if let slot = slotIndex { return EcoThemePalette.load(slot: slot) }
        return EcoThemePalette.template(self)
    }

    var accent: Color {
        if let savedPalette { return Color(themeHex: savedPalette.colors[1]) }
        return Color(themeHex: EcoThemePalette.template(self).colors[1])
    }
    var secondary: Color {
        if let savedPalette { return Color(themeHex: savedPalette.colors[2]) }
        return Color(themeHex: EcoThemePalette.template(self).colors[2])
    }
    var backdrop: Color {
        if let savedPalette { return Color(themeHex: savedPalette.colors[0]) }
        return Color(red: 0.015, green: 0.016, blue: 0.019)
    }
    var steel: Color {
        if let savedPalette { return Color(themeHex: savedPalette.colors[3]) }
        return Color(red: 0.85, green: 0.87, blue: 0.89)
    }
    var shadowAccent: Color { secondary.opacity(0.68) }

    // Il bagliore è proprietà del tema salvato, non una preferenza globale.
    // Intensità indipendenti per ciascun elemento luminoso (109).
    func glow(for role: Int) -> Double {
        savedPalette?.glow(for: role)
            ?? EcoThemePalette.template(self).glow(for: role)
    }
    static func glowForRole(_ role: Int) -> Double {
        EcoThemePalette.active?.glow(for: role)
            ?? EcoThemePalette.defaultGlowLevels(legacyGlow: 0.60)[role]
    }
    // Build 106: direzione fissa 0° e intensità separate per i due estremi.
    // Il vecchio angolo resta nel modello di salvataggio, non nel rendering.
    var gradientLightIntensity: Double { savedPalette?.lightIntensity ?? 1 }
    var gradientShadowIntensity: Double { savedPalette?.shadowIntensity ?? 1 }
    var dayGradientLightIntensity: Double { savedPalette?.dayLightIntensity ?? 1 }
    var dayGradientShadowIntensity: Double { savedPalette?.dayShadowIntensity ?? 1 }
    var gradientLightOpacity: Double { savedPalette?.lightOpacity ?? 1 }
    var gradientShadowOpacity: Double { savedPalette?.shadowOpacity ?? 1 }
    var gradientHighOpacity: Double { savedPalette?.highOpacity ?? 0.35 }
    var gradientLowOpacity: Double { savedPalette?.lowOpacity ?? 0.35 }
    var dayGradientLightOpacity: Double { savedPalette?.dayLightOpacity ?? 1 }
    var dayGradientShadowOpacity: Double { savedPalette?.dayShadowOpacity ?? 1 }
    var dayGradientHighOpacity: Double { savedPalette?.dayHighOpacity ?? dayTopBar.highIntensity }
    var dayGradientLowOpacity: Double { savedPalette?.dayLowOpacity ?? dayTopBar.lowIntensity }

    // Build 101: configurazione Day indipendente dai 5 ruoli Night.
    // Per i kit predefiniti (senza slot) ricava una tavolozza diurna chiara.
    var dayTopBar: EcoDayTopBarPalette {
        savedPalette?.dayTopBar
            ?? EcoDayTopBarPalette.derived(from: EcoThemePalette.template(self).colors)
    }

    // Build 88: ruoli colore salvati e riattivati sul nuovo layer GPS.
    var topBarGradientStart: Color {
        Color(themeHex: savedPalette?.colors[15] ?? EcoThemePalette.template(self).colors[15])
    }
    var topBarGradientEnd: Color {
        Color(themeHex: savedPalette?.colors[16] ?? EcoThemePalette.template(self).colors[16])
    }
    var topBarUnderGlow: Color {
        Color(themeHex: savedPalette?.colors[2] ?? EcoThemePalette.template(self).colors[2])
    }
    // Build 91: le due dissolvenze verticali hanno colori e
    // intensità autonomi, persistenti nel tema personalizzato.
    var topBarHighFade: Color {
        Color(themeHex: savedPalette?.colors[19] ?? EcoThemePalette.template(self).colors[19])
    }
    var topBarLowFade: Color {
        Color(themeHex: savedPalette?.colors[20] ?? EcoThemePalette.template(self).colors[20])
    }
    var topBarHighFadeIntensity: Double {
        savedPalette?.topFadeIntensity ?? 0.35
    }
    var topBarLowFadeIntensity: Double {
        savedPalette?.bottomFadeIntensity ?? 0.35
    }
    // Build 95: colore separato del cerchio sopra la top bar. Il default
    // coincide con l'accento del tema; i vecchi slot migrano senza perdite.
    var concentricRingColor: Color {
        if let savedPalette, savedPalette.colors.count > 21 {
            return Color(themeHex: savedPalette.colors[21])
        }
        return accent
    }
    var innerRingColor: Color {
        if let savedPalette, savedPalette.colors.count > 22 {
            return Color(themeHex: savedPalette.colors[22])
        }
        return accent
    }
    var inclinometerRingColor: Color {
        Color(themeHex: (savedPalette ?? EcoThemePalette.template(self)).inclinometerColors[0])
    }
    var inclinometerHorizonColor: Color {
        Color(themeHex: (savedPalette ?? EcoThemePalette.template(self)).inclinometerColors[1])
    }
    var inclinometerVehicleColor: Color {
        Color(themeHex: (savedPalette ?? EcoThemePalette.template(self)).inclinometerColors[2])
    }
    var compassNeedleColor: Color {
        Color(themeHex: (savedPalette ?? EcoThemePalette.template(self)).inclinometerColors[3])
    }
    var gForceMarkerColor: Color {
        Color(themeHex: (savedPalette ?? EcoThemePalette.template(self)).inclinometerColors[4])
    }
    var altitudeGraphColor: Color {
        Color(themeHex: savedPalette?.altitudeGraphColor ?? EcoThemePalette.template(self).altitudeGraphColor)
    }
    var altitudeGraphGlow: Double { savedPalette?.altitudeGraphGlow ?? 0.55 }
    // Le barre mantengono i ruoli storici, invariati.
    // Barre e recupero energia usano la palette attiva, non soltanto la preview.
    static var barDark: Color {
        Color(themeHex: EcoThemePalette.active?.colors[4] ?? "#8C051F")
    }
    static var barMid: Color {
        Color(themeHex: EcoThemePalette.active?.colors[5] ?? "#E90F3B")
    }
    static var barBright: Color {
        Color(themeHex: EcoThemePalette.active?.colors[6] ?? "#FC3352")
    }
    static var regenAccent: Color {
        // Build 104: la cifra kW in rigenerazione usa lo stesso colore
        // dei segmenti energia in entrata; ruolo storico 7 conservato
        // solo per migrazione dei temi, non più selezionabile.
        Color(themeHex: EcoThemePalette.active?.colors[9] ?? "#2BBAFF")
    }
    // Le corone sono indipendenti dai testi e dai numeri.
    static var dischargeAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[8] ?? "#FA2B2E")
    }
    static var recoveryRingAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[9] ?? "#2BBAFF")
    }
    static var speedLEDAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[10] ?? "#FF7008")
    }
    static var speedLimitAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[17] ?? "#FF3B30")
    }
    static var accelerationAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[18] ?? "#FF9A1F")
    }
    static var speedDigitsAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[11] ?? "#FA2B2E")
    }
    static var turnRightAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[12] ?? "#FFFFFF")
    }
    static var turnLeftAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[13] ?? "#FFFFFF")
    }
    // Ruolo storico GPS, conservato nelle palette personalizzate.
    // Il colore energia del nuovo LED usa invece i ruoli 8 e 9.
    static var decelerationAccent: Color {
        Color(themeHex: EcoThemePalette.active?.colors[14] ?? "#38BDF8")
    }

    var previewPalette: [Color] {
        if let savedPalette {
            return savedPalette.colors.map { Color(themeHex: $0) }
        }
        return [backdrop, accent, secondary, steel] +
            EcoThemePalette.standardBarColors.map { Color(themeHex: $0) }
    }
}

// Le due barre arancioni usano l'identico raggio in punti, non solo una curva simile.
// Path.addArc(...) imposta archi circolari tangenti ai segmenti, senza gradini.
enum CockpitContourGeometry {
    static func cornerRadius(in size: CGSize) -> CGFloat {
        min(size.height * 0.075, size.width * 0.032)
    }

    static func roundedPath(points: [CGPoint], corners: Set<Int>, radius: CGFloat) -> Path {
        var path = Path()
        guard points.count >= 2 else { return path }
        path.move(to: points[0])
        for i in 1..<(points.count - 1) {
            if corners.contains(i) {
                path.addArc(tangent1End: points[i], tangent2End: points[i + 1], radius: radius)
            } else {
                path.addLine(to: points[i])
            }
        }
        path.addLine(to: points[points.count - 1])
        return path
    }
}

// Sfondo cockpit liscio, privo di qualsiasi trama in fibra di carbonio.
private struct CarbonBackdrop: View {
    @Environment(\.colorScheme) private var colorScheme
    let theme: CockpitTheme
    var body: some View {
        GeometryReader { geo in
            ZStack {
                colorScheme == .light
                    ? Color(red: 0.94, green: 0.96, blue: 0.985)
                    : theme.backdrop
                LinearGradient(colors: colorScheme == .light
                    ? [Color.white.opacity(0.45), .clear, Color(red: 0.75, green: 0.80, blue: 0.88).opacity(0.25)]
                    : [.black.opacity(0.55), .clear, .black.opacity(0.70)],
                    startPoint: .top, endPoint: .bottom)
                RadialGradient(colors: colorScheme == .light
                    ? [theme.accent.opacity(0.07), .clear, .white.opacity(0.08)]
                    : [theme.secondary.opacity(0.14), .clear, .black.opacity(0.56)],
                    center: .center, startRadius: 0,
                    endRadius: max(geo.size.width, geo.size.height) * 0.62)
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .allowsHitTesting(false)
    }
}

// EJ 1.23 — sfumatura grigio antracite SOPRA la top bar, presente in entrambe le
// modalità e indipendente dal tema colore selezionato.
private struct CockpitTopSoftShade: View {
    @Environment(\.colorScheme) private var colorScheme
    var body: some View {
        GeometryReader { geo in
            LinearGradient(stops: [
                .init(color: colorScheme == .light ? Color.white.opacity(0.83) : Color(white: 0.30).opacity(0.38), location: 0),
                .init(color: colorScheme == .light ? Color.white.opacity(0.34) : Color(white: 0.23).opacity(0.26), location: 0.48),
                .init(color: colorScheme == .light ? Color.white.opacity(0.08) : Color(white: 0.14).opacity(0.08), location: 0.82),
                .init(color: .clear, location: 1)
            ], startPoint: .top, endPoint: .bottom)
            .frame(width: geo.size.width, height: geo.size.height * 0.125,
                   alignment: .top)
            .frame(width: geo.size.width, height: geo.size.height,
                   alignment: .top)
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

// Un'unica ala per lato; bordo morbido e due sottili fenditure luminose.
// L'ala è disegnata sotto il disco opaco della strumentazione, come nel riferimento.
// Barre reali sotto ciascuna lettura: se il valore manca non c'è alcun riempimento.
// I riferimenti di scala sono configurabili e NON modificano limiti di sicurezza.
private struct WingReading {
    let value: String
    let title: String
    let icon: String
    let showsBar: Bool
    let fraction: Double?
}

private struct MetricGlowBar: View {
    let fraction: Double?
    let theme: CockpitTheme

    var body: some View {
        GeometryReader { geometry in
            let w = geometry.size.width
            let h = geometry.size.height
            let progress = fraction.map { Swift.min(1, Swift.max(0, $0)) }
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(LinearGradient(colors: [Color(white: 0.09), Color(white: 0.25), Color(white: 0.14)],
                                         startPoint: .top, endPoint: .bottom))
                Capsule()
                    .stroke(LinearGradient(colors: [.white.opacity(0.34), .white.opacity(0.12)],
                                           startPoint: .top, endPoint: .bottom),
                            lineWidth: Swift.max(0.8, h * 0.08))
                if let progress, progress > 0 {
                    let fillWidth = Swift.min(w - h * 0.18,
                                              Swift.max(1.0, w * CGFloat(progress) - h * 0.18))
                    Capsule()
                        .fill(LinearGradient(stops: [
                            .init(color: CockpitTheme.barDark, location: 0),
                            .init(color: CockpitTheme.barMid, location: 0.70),
                            .init(color: CockpitTheme.barBright, location: 1)
                        ], startPoint: .leading, endPoint: .trailing))
                        .frame(width: fillWidth, height: h * 0.84)
                        .padding(.leading, h * 0.10)
                        .shadow(color: CockpitTheme.barDark.opacity(
                            0.20 * CockpitTheme.glowForRole(4)), radius: h * 0.8)
                        .shadow(color: CockpitTheme.barMid.opacity(
                            0.30 * CockpitTheme.glowForRole(5)), radius: h * 0.75)
                        .shadow(color: CockpitTheme.barBright.opacity(
                            0.45 * CockpitTheme.glowForRole(6)), radius: h * 0.7)
                }
            }
            .frame(width: w, height: h)
        }
        .animation(.easeInOut(duration: 0.35), value: fraction)
        .accessibilityValue(fraction.map { "\(Int(($0 * 100).rounded())) percento della scala grafica" } ?? "Nessun dato")
    }
}

// Sei schede indipendenti, come nel cockpit finale approvato.
// Le tre letture in chilometri NON hanno barre, neppure quando il GPS è attivo.
private struct PremiumWing: View {
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var gps: GPSRideManager
    let readings: [WingReading]
    let theme: CockpitTheme
    let left: Bool

    var body: some View {
        GeometryReader { geometry in
            let w = geometry.size.width
            let h = geometry.size.height
            let gap = max(6, h * 0.029)
            let tileHeight = (h - 2 * gap) / 3
            VStack(spacing: gap) {
                ForEach(readings.indices, id: \.self) { index in
                    let reading = readings[index]
                    if reading.title == "Trip parziale" {
                        metricTile(reading, width: w, height: tileHeight)
                            .contentShape(Rectangle())
                            .onLongPressGesture(minimumDuration: 1.3) {
                                gps.resetTrip()
                                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                            }
                            .accessibilityElement(children: .combine)
                            .accessibilityLabel("Chilometri parziali: \(reading.value)")
                            .accessibilityHint("Tieni premuto per 1,3 secondi per azzerare il parziale.")
                            .accessibilityAction(named: "Azzera chilometri parziali") {
                                gps.resetTrip()
                            }
                    } else {
                        metricTile(reading, width: w, height: tileHeight)
                            .accessibilityElement(children: .combine)
                            .accessibilityLabel("\(reading.title): \(reading.value)")
                    }
                }
            }
            .frame(width: w, height: h)
        }
        .accessibilityElement(children: .contain)
    }

    private func metricTile(_ reading: WingReading, width: CGFloat, height: CGFloat) -> some View {
        let inset = width * 0.355
        let iconSide = min(height * 0.38, width * 0.095)
        let icon = ZStack {
            Circle()
                .stroke(theme.accent, lineWidth: max(1.5, height * 0.020))
                .shadow(color: theme.accent.opacity(0.35 * theme.glow(for: 1)), radius: 3)
            if reading.icon == "voltage" {
                Text("V")
                    .font(.system(size: iconSide * 0.54, weight: .bold))
                    .foregroundStyle(colorScheme == .light ? Color(white: 0.15) : .white)
            } else {
                Image(systemName: reading.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: iconSide * 0.54, height: iconSide * 0.54)
                    .foregroundStyle(theme.accent)
            }
        }
        .frame(width: iconSide, height: iconSide)

        return ZStack {
            RoundedRectangle(cornerRadius: height * 0.28, style: .continuous)
                .fill(LinearGradient(colors: colorScheme == .light
                    ? [Color.white, Color(red: 0.86, green: 0.89, blue: 0.94)]
                    : [Color(white: 0.105), Color(white: 0.045)],
                    startPoint: .top, endPoint: .bottom))
                .overlay {
                    RoundedRectangle(cornerRadius: height * 0.28, style: .continuous)
                        .stroke(LinearGradient(colors: [.white.opacity(0.52), .white.opacity(0.09),
                                                        .white.opacity(0.36)],
                                               startPoint: .top, endPoint: .bottom), lineWidth: 1.0)
                }
                .shadow(color: .black.opacity(0.75), radius: height * 0.08, y: 3)
            VStack(alignment: left ? .trailing : .leading, spacing: 0) {
                HStack(spacing: max(7, width * 0.024)) {
                    if left { Spacer(minLength: 0) }
                    // Sinistra: VALORE + ICONA, destra: ICONA + VALORE.
                    if !left { icon }
                    Text(reading.value)
                        .font(.system(size: min(height * 0.31, width * 0.075), weight: .bold))
                        .monospacedDigit()
                        .lineLimit(1)
                        .minimumScaleFactor(0.48)
                        .foregroundStyle(colorScheme == .light ? Color(white: 0.15) : .white)
                        .shadow(color: .black.opacity(colorScheme == .light ? 0.08 : 0.85), radius: 2, y: 2)
                    if left { icon }
                    if !left { Spacer(minLength: 0) }
                }
                .frame(maxWidth: .infinity)
                .frame(height: reading.showsBar ? height * 0.72 : height * 0.97)
                if reading.showsBar {
                    MetricGlowBar(fraction: reading.fraction, theme: theme)
                        .frame(width: width * 0.54, height: max(5, height * 0.085))
                }
            }
            .padding(.leading, left ? width * 0.035 : inset)
            .padding(.trailing, left ? inset : width * 0.035)
        }
        .frame(width: width, height: height)
    }
}

// EJ 1.17 — unica linea di top bar, con raccordi laterali C1 attorno alla corona.
// Si estende su tutta la larghezza ed è coperta naturalmente dal quadrante opaco.
private struct ContinuousHorizonLine: View {
    let theme: CockpitTheme
    var body: some View {
        GeometryReader { geometry in
            let w = geometry.size.width
            let h = geometry.size.height
            // Due raccordi della top bar con lo stesso raggio circolare della downbar.
            // Il centro rimane dietro al quadrante grazie alla maschera esistente.
            let line = CockpitContourGeometry.roundedPath(points: [
                CGPoint(x: 0, y: h * 0.099),
                CGPoint(x: w * 0.255, y: h * 0.099),
                CGPoint(x: w * 0.355, y: h * 0.252),
                CGPoint(x: w * 0.645, y: h * 0.252),
                CGPoint(x: w * 0.745, y: h * 0.099),
                CGPoint(x: w, y: h * 0.099)
            ], corners: [1, 4], radius: CockpitContourGeometry.cornerRadius(in: geometry.size))
            // Il contorno della top bar scompare dietro il tachimetro.
            // Maschera a foro centrale con bordo oltre il LED esterno: nessuna
            // diagonale arancione attraversa gli anelli visibili del quadrante.
            let ringCenter = CGPoint(x: w * 0.50, y: h * 0.507)
            let ringRadius = min(h * 0.982, w * 0.57) * 0.506
            let visibleOutsideRing = Path { p in
                p.addRect(CGRect(x: 0, y: 0, width: w, height: h))
                p.addEllipse(in: CGRect(x: ringCenter.x - ringRadius,
                                        y: ringCenter.y - ringRadius,
                                        width: ringRadius * 2, height: ringRadius * 2))
            }
            ZStack {
                line.stroke(theme.accent.opacity(0.31 * theme.glow(for: 1)),
                            lineWidth: max(5, h * 0.010))
                    .blur(radius: max(4, h * 0.012))
                line.stroke(theme.accent.opacity(0.77 * theme.glow(for: 1)),
                            lineWidth: max(2.5, h * 0.004))
                    .blur(radius: max(2, h * 0.004))
                line.stroke(theme.accent,
                            style: StrokeStyle(lineWidth: max(1.4, h * 0.002), lineCap: .round))
            }
            .frame(width: w, height: h)
            .mask(visibleOutsideRing.fill(style: FillStyle(eoFill: true)))
            // Dissolvi i due fianchi della top bar poco prima dell'anello
            // arancione: evita l'interruzione luminosa netta segnata in rosso.
            .mask(RadialGradient(stops: [
                .init(color: .clear, location: 0),
                .init(color: .white, location: 1)
            ], center: UnitPoint(x: 0.50, y: 0.507),
               startRadius: ringRadius, endRadius: ringRadius + max(18, h * 0.070)))
        }
        .allowsHitTesting(false)
    }
}

// Disegniamo il pittogramma: alcuni iOS non possiedono 'bluetooth' fra gli SF Symbols.
struct BluetoothGlyph:View {
    @Environment(\.colorScheme) private var colorScheme
    var body:some View {
        GeometryReader { proxy in
            let w=proxy.size.width, h=proxy.size.height
            Path { p in
                p.move(to:CGPoint(x:w*0.50,y:h*0.04))
                p.addLine(to:CGPoint(x:w*0.50,y:h*0.96))
                p.move(to:CGPoint(x:w*0.50,y:h*0.04))
                p.addLine(to:CGPoint(x:w*0.79,y:h*0.27))
                p.addLine(to:CGPoint(x:w*0.23,y:h*0.74))
                p.move(to:CGPoint(x:w*0.23,y:h*0.27))
                p.addLine(to:CGPoint(x:w*0.79,y:h*0.73))
                p.addLine(to:CGPoint(x:w*0.50,y:h*0.96))
            }
            .stroke(colorScheme == .light ? Color(white: 0.16) : .white,
                    style:StrokeStyle(lineWidth:max(1.5,w*0.105),lineCap:.round,lineJoin:.round))
        }
        .accessibilityLabel("Bluetooth")
    }
}

// L'anello arancione della Home rimane circolare, ma termina ESATTAMENTE
// quando incontra il profilo del ponte kW: stessa geometria del ponte,
// non un arco abbreviato arbitrariamente e non un cerchio completo.
// Sottraiamo con even-odd l'area sottostante al ContinuousLowerLine.
private struct HomeRingBridgeMask: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width, h = rect.height
        let controlsHeight = max(51, min(83, h * 0.105))
        let buttonSide = min(controlsHeight * 0.96, w * 0.059)
        let groupEnd = max(12, w * 0.018) + 4 * buttonSide + 3 * w * 0.010
        let footX = min(CGFloat(0.342), max(CGFloat(0.323),
                                             groupEnd / w + 0.035))
        var beneathBridge = ContinuousLowerLine().path(in: rect)
        beneathBridge.addLine(to: CGPoint(x: w * (1 - footX), y: h))
        beneathBridge.addLine(to: CGPoint(x: w * footX, y: h))
        beneathBridge.closeSubpath()
        var visible = Path()
        visible.addRect(rect)
        visible.addPath(beneathBridge)
        return visible
    }
}

// Sfumatura limitata agli ultimi centimetri visivi dei due fianchi
// arancioni: l'intersezione reale con il ponte kW stabilisce il punto
// finale, senza ripristinare il vecchio arco né sfumare la parte alta.
private struct HomeRingTerminalFade: View {
    var body: some View {
        GeometryReader { geometry in
            let h = geometry.size.height
            let contactY = Self.ringBridgeContactY(in: geometry.size)
            let fadeStart = max(0, (contactY - max(20, h * 0.075)) / h)
            let fadeEnd = min(1, contactY / h)
            LinearGradient(stops: [
                .init(color: .white, location: 0),
                .init(color: .white, location: fadeStart),
                .init(color: .clear, location: fadeEnd),
                .init(color: .clear, location: 1)
            ], startPoint: .top, endPoint: .bottom)
        }
        .allowsHitTesting(false)
    }

    private static func ringBridgeContactY(in size: CGSize) -> CGFloat {
        let w = size.width, h = size.height
        let dialSize = min(h * 0.982, w * 0.57)
        let radius = dialSize * 0.985 * 0.5
        let center = CGPoint(x: w * 0.5, y: h * 0.507)
        let controlsHeight = max(51, min(83, h * 0.105))
        let buttonSide = min(controlsHeight * 0.96, w * 0.059)
        let groupEnd = max(12, w * 0.018) + 4 * buttonSide + 3 * w * 0.010
        let footX = min(CGFloat(0.342), max(CGFloat(0.323), groupEnd / w + 0.035))
        let foot = CGPoint(x: w * footX, y: h * 0.985)
        let knee = CGPoint(x: w * 0.385, y: h * 0.790)
        func distanceSquaredMinusRadius(_ fraction: CGFloat) -> CGFloat {
            let x = foot.x + (knee.x - foot.x) * fraction - center.x
            let y = foot.y + (knee.y - foot.y) * fraction - center.y
            return x * x + y * y - radius * radius
        }
        // Bisezione robusta: i terminali sono simmetrici rispetto al centro.
        guard distanceSquaredMinusRadius(0) > 0,
              distanceSquaredMinusRadius(1) < 0 else { return h * 0.92 }
        var lo: CGFloat = 0
        var hi: CGFloat = 1
        for _ in 0..<30 {
            let middle = (lo + hi) / 2
            if distanceSquaredMinusRadius(middle) > 0 { lo = middle }
            else { hi = middle }
        }
        return foot.y + (knee.y - foot.y) * ((lo + hi) / 2)
    }
}

// Condiviso fra Home e GPS: una manovra ha sempre la stessa icona.
private enum GPSManeuverIcon {
    static func symbol(for instruction: String) -> String {
        let hint = instruction.lowercased()
        if hint.contains("inversion") || hint.contains("uturn") || hint.contains("u-turn") {
            return "arrow.uturn.left"
        }
        if hint.contains("rotond") || hint.contains("roundabout") { return "arrow.clockwise" }
        if hint.contains("sinistr") || hint.contains("left") { return "arrow.turn.up.left" }
        if hint.contains("destr") || hint.contains("right") { return "arrow.turn.up.right" }
        return "arrow.up"
    }
}

// Ritaglio geometrico per le sei schede Home: le card restano
// completamente FUORI dal disco tachimetro anche in modalità chiara.
// Si ritaglia dal gruppo delle ali, senza introdurre un disco bianco opaco.
private struct DayWingOutsideDial: Shape {
    let center: CGPoint
    let radius: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.addRect(rect)
        path.addEllipse(in: CGRect(x: center.x - radius, y: center.y - radius,
                                  width: radius * 2, height: radius * 2))
        return path
    }
}


// Orologio locale dell'iPhone: data corrente indipendente dal tick della telemetria,
 // aggiornamento periodico e impostazioni di lingua/fuso sempre aggiornate da iOS.
private struct SystemClockText: View {
    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { timeline in
            Text(timeline.date.formatted(
                Date.FormatStyle(date: .omitted, time: .shortened,
                                 locale: .autoupdatingCurrent,
                                 timeZone: .autoupdatingCurrent)))
        }
    }
}

struct CockpitDashboard:View {
    @StateObject private var navigation = EcoNavigationStore.shared
    @EnvironmentObject private var powerMotion: EcoPowerMotionManager
    @AppStorage("ecojumbo.vehicle.mode") private var vehicleMode = EcoVehicleMode.bms.rawValue
    @AppStorage("ecojumbo.vehicle.fullRangeKm") private var fullRangeKm = 0.0
    @AppStorage("ecojumbo.vehicle.averageSpeedScaleKmh") private var averageSpeedScaleKmh = 130.0
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var gps:GPSRideManager
    @EnvironmentObject private var bluetooth:JKBluetoothManager
    let theme:CockpitTheme
    let now:Date
    @AppStorage("ecojumbo.bars.averagePowerMaxKW") private var averagePowerMaxKW = 5.0
    private var live:JKSnapshot? {
        guard vehicleMode == EcoVehicleMode.bms.rawValue,
              bluetooth.isConnected, let snap=bluetooth.snapshot,
              abs(now.timeIntervalSince(snap.date)) < 10 else {return nil}
        return snap
    }
    private var liveSpeed:Double? { gps.currentSpeed(at:now) }
    private var rangeKm:Double? {
        guard let live, let km=bluetooth.session.observedTripKm,
              km>=5, bluetooth.session.dischargedKWh>0.1 else {return nil}
        let spent=bluetooth.session.dischargedKWh/km
        guard spent>0.001 else {return nil}
        return min(999,live.remainingAh*live.voltage/1000/spent)
    }

    private var leftRows: [WingReading] {
        if vehicleMode == EcoVehicleMode.universal.rawValue {
            let fuel = gps.universalEstimatedFuelFraction(fullRange: fullRangeKm)
            let remaining = gps.universalEstimatedRemainingKm(fullRange: fullRangeKm)
            let average = gps.averageMovingSpeedKmh
            return [
                WingReading(value: fuel.map { String(format: "%.0f%%", $0 * 100) } ?? "—%",
                            title: "Carburante stimato", icon: "fuelpump.fill", showsBar: true,
                            fraction: fuel),
                WingReading(value: average.map { String(format: "%.1f km/h", $0) } ?? "— km/h",
                            title: "Velocità media GPS", icon: "speedometer", showsBar: true,
                            fraction: average.flatMap {
                                CockpitBarMath.unit($0, maximum: averageSpeedScaleKmh)
                            }),
                WingReading(value: remaining.map { String(format: "%.0f km", $0) } ?? "— km",
                            title: "Autonomia stimata", icon: "road.lanes", showsBar: false,
                            fraction: nil)
            ]
        }
        return [
            WingReading(value: live.map { "\($0.soc)%" } ?? "—%",
                        title: "Carica residua", icon: "bolt.fill", showsBar: true,
                        fraction: CockpitBarMath.unit(live.map { Double($0.soc) }, maximum: 100)),
            WingReading(value: live.map { String(format: "%.1f V", $0.voltage) } ?? "— V",
                        title: "Tensione batteria", icon: "voltage", showsBar: true,
                        fraction: CockpitBarMath.unit(live?.voltage, minimum: 50, maximum: 73)),
            WingReading(value: rangeKm.map { String(format: "%.0f km", $0) } ?? "— km",
                        title: "Autonomia stimata", icon: "road.lanes", showsBar: false,
                        fraction: nil)
        ]
    }
    private var rightRows: [WingReading] {
        if vehicleMode == EcoVehicleMode.universal.rawValue {
            let flow = powerMotion.currentFlow(at: now)
            let description: String
            switch flow {
            case .incoming: description = "DECEL."
            case .outgoing: description = "ACCEL."
            case .neutral: description = "—"
            }
            return [
                WingReading(value: description,
                            title: "Movimento inerziale", icon: "gyroscope", showsBar: false,
                            fraction: nil),
                WingReading(value: String(format: "%.1f km", gps.tripKm),
                            title: "Trip parziale", icon: "mappin", showsBar: false,
                            fraction: nil),
                WingReading(value: gps.hasOdometer
                            ? String(format: "%.0f km", gps.totalKm) : "— km",
                            title: "Chilometraggio GPS", icon: "speedometer", showsBar: false,
                            fraction: nil)
            ]
        }
        // Potenza istantanea: dalla lettura corrente del JK BMS, non da una media.
        let instantKW = live.map { -($0.power) / 1000.0 }
        // Il valore persistito è valido anche senza segnale GPS: dopo il reset mostra 0,0.
        let partial = gps.tripKm
        let total = gps.hasOdometer ? gps.totalKm : nil
        return [
            WingReading(value: instantKW.map { String(format: "%.1f kW", $0) } ?? "— kW",
                        title: "Potenza istantanea", icon: "chart.bar.fill", showsBar: true,
                        fraction: CockpitBarMath.unit(instantKW.map { abs($0) }, maximum: averagePowerMaxKW)),
            WingReading(value: String(format: "%.1f km", partial),
                        title: "Trip parziale", icon: "mappin", showsBar: false,
                        fraction: nil),
            WingReading(value: total.map { String(format: "%.0f km", $0) } ?? "— km",
                        title: "Chilometraggio scooter", icon: "speedometer", showsBar: false,
                        fraction: nil)
        ]
    }

    var body:some View {
        GeometryReader { geo in
            let w=geo.size.width,h=geo.size.height
            let headerHeight = h * 0.125
            let wingHeight = h * 0.455
            let wingWidth = w * 0.390
            // Margine reale su entrambi i lati: le ali non toccano il display.
            let wingInset = max(5, w * 0.006)
            // Diametro al 98,2% dell’altezza; centro al 50,7% in landscape.
            // Intero quadrante all’interno del display su tutti gli iPhone supportati.
            let dialSize = min(h * 0.982, w * 0.57)
            ZStack(alignment: .topLeading) {
                CarbonBackdrop(theme: theme)
                CockpitTopSoftShade()
                    .frame(width: w, height: h)
                    .zIndex(0)


                ZStack {
                    PremiumWing(readings: leftRows, theme: theme, left: true)
                        .frame(width: wingWidth, height: wingHeight)
                        .position(x: wingInset + wingWidth / 2, y: h * 0.490)
                    PremiumWing(readings: rightRows, theme: theme, left: false)
                        .frame(width: wingWidth, height: wingHeight)
                        .position(x: w - wingInset - wingWidth / 2, y: h * 0.490)
                }
                .frame(width: w, height: h)
                .mask {
                    if colorScheme == .light {
                        DayWingOutsideDial(center: CGPoint(x: w * 0.50, y: h * 0.507),
                                           radius: dialSize * 0.495)
                            .fill(style: FillStyle(eoFill: true))
                    } else {
                        Rectangle().fill(.white)
                    }
                }
                .zIndex(1)

                // Disco carbonio opaco in PRIMO PIANO: i dati laterali restano dietro.
                OpenSpeedCluster(speed: liveSpeed,
                                 incomingPower: live.map { Swift.max(0, $0.power) },
                                 outgoingPower: live.map { Swift.max(0, -$0.power) },
                                 theme: theme,
                                 navigationArrow: navigation.isNavigating
                                     ? GPSManeuverIcon.symbol(for: navigation.guidanceInstruction)
                                     : nil,
                                 navigationInstruction: navigation.guidanceInstruction,
                                 navigationDistance: navigation.isNavigating &&
                                     navigation.guidanceDistanceMeters != nil
                                     ? navigation.guidanceDistanceLabel : nil)
                    .frame(width: dialSize, height: dialSize)
                    .position(x: w / 2, y: h * 0.507)
                    .zIndex(30)

                // Il cerchio resta concentricamente IDENTICO alla build 30,
                // ma i fianchi terminano sul ponte inferiore sopra i kW,
                // come nell'immagine: non ripristiniamo l'arco corto della 25.
                ZStack {
                    Circle()
                        .stroke(theme.accent.opacity(0.53), lineWidth: max(3, h * 0.009))
                        .blur(radius: h * 0.014)
                        .frame(width: dialSize * 0.985, height: dialSize * 0.985)
                        .position(x: w * 0.50, y: h * 0.507)
                    Circle()
                        .stroke(theme.accent.opacity(0.96), lineWidth: max(1.4, h * 0.002))
                        .frame(width: dialSize * 0.985, height: dialSize * 0.985)
                        .position(x: w * 0.50, y: h * 0.507)
                }
                .frame(width: w, height: h)
                .mask(HomeRingBridgeMask().fill(style: FillStyle(eoFill: true)))
                .mask(HomeRingTerminalFade())
                .allowsHitTesting(false)
                .zIndex(33)
                ContinuousHorizonLine(theme: theme)
                    .frame(width: w, height: h)
                    .zIndex(2)
                topInfoBar(height: headerHeight, width: w)
                    .frame(width: w, height: headerHeight)
                    .zIndex(40)
                // Temperatura sotto il logo e sotto la top bar, lontano dal tachimetro.
                EcoOutsideTemperature(now: now)
                    .frame(width: min(136, w * 0.108))
                    .position(x: max(12, w * 0.016) + min(136, w * 0.108) / 2,
                              y: h * 0.158)
                    .zIndex(41)

            }
            .frame(width:w,height:h)
            .clipped()
        }
        .accessibilityElement(children:.contain)
        .accessibilityLabel("Cruscotto Ecojumbo")
    }

    private func topInfoBar(height: CGFloat, width: CGFloat) -> some View {
        HStack(spacing: max(7, height * 0.20)) {
            Image("EcojumboMark")
                .resizable().scaledToFit()
                .frame(width: height * 0.73, height: height * 0.72)
                .accessibilityLabel("Ecojumbo")
            Rectangle().fill(colorScheme == .light
                                 ? Color.black.opacity(0.33) : .white.opacity(0.55))
                .frame(width: 1, height: height * 0.40)
            SystemClockText()
                .font(.system(size: height * 0.44, weight: .bold))
                .monospacedDigit()
                .lineLimit(1)
                .accessibilityLabel("Ora corrente")
            Spacer(minLength: 0)
            Image(systemName: "location.north.fill")
                .foregroundStyle(colorScheme == .light ? Color(white: 0.16) : .white)
                .accessibilityLabel("GPS")
            Circle().fill(liveSpeed == nil ? Color.gray : theme.accent)
                .frame(width: max(5, height * 0.14), height: max(5, height * 0.14))
                .accessibilityLabel(liveSpeed == nil ? "GPS non disponibile" : "GPS attivo")
            Rectangle().fill(colorScheme == .light
                                 ? Color.black.opacity(0.33) : .white.opacity(0.55))
                .frame(width: 1, height: height * 0.43).padding(.horizontal, 2)
            BluetoothGlyph().frame(width: height * 0.27, height: height * 0.43)
            Circle().fill(live == nil ? Color.gray : theme.accent)
                .frame(width: max(5, height * 0.14), height: max(5, height * 0.14))
                .accessibilityLabel(live == nil ? "BMS non disponibile" : "BMS collegato")
            Rectangle().fill(colorScheme == .light
                                 ? Color.black.opacity(0.33) : .white.opacity(0.55))
                .frame(width: 1, height: height * 0.43).padding(.horizontal, 2)
            PhoneChargeMeter()
        }
        .font(.system(size: max(13, height * 0.34), weight: .medium))
        .foregroundStyle(colorScheme == .light ? Color(white: 0.15) : .white)
        .padding(.horizontal, max(14, width * 0.031))
        .padding(.bottom, height * 0.08)
    }
}

private struct PhoneChargeMeter: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var batteryLevel: Float = -1

    private var chargePercent: Int? {
        guard batteryLevel.isFinite, (0...1).contains(batteryLevel) else { return nil }
        return Int((batteryLevel * 100).rounded())
    }

    private var batterySymbol: String {
        guard let percent = chargePercent else { return "battery.0percent" }
        switch percent {
        case ..<13: return "battery.0percent"
        case ..<38: return "battery.25percent"
        case ..<63: return "battery.50percent"
        case ..<88: return "battery.75percent"
        default: return "battery.100percent"
        }
    }

    private func refreshBatteryLevel() {
        UIDevice.current.isBatteryMonitoringEnabled = true
        batteryLevel = UIDevice.current.batteryLevel
    }

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: batterySymbol)
            Text(chargePercent.map { "\($0)%" } ?? "—%")
                .monospacedDigit()
        }
        .onAppear(perform: refreshBatteryLevel)
        .onReceive(NotificationCenter.default.publisher(
            for: UIDevice.batteryLevelDidChangeNotification)) { _ in
                refreshBatteryLevel()
        }
        .onReceive(NotificationCenter.default.publisher(
            for: UIDevice.batteryStateDidChangeNotification)) { _ in
                refreshBatteryLevel()
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { refreshBatteryLevel() }
        }
    }
}

// Arco in coordinate di schermo: zero gradi = destra, 90 = basso.
private struct GaugeArc: Shape {
    let start: Double
    let end: Double
    var fraction: Double = 1
    var animatableData: Double {
        get { fraction }
        set { fraction = newValue }
    }
    func path(in rect: CGRect) -> Path {
        let f=max(0,min(1,fraction))
        guard f>0 else {return Path()}
        let rad=min(rect.width,rect.height)*0.5
        var path=Path()
        for i in 0...120 {
            let a=(start+(end-start)*Double(i)/120*f)*Double.pi/180
            let pt=CGPoint(x: rect.midX + rad * CGFloat(Darwin.cos(a)), y: rect.midY + rad * CGFloat(Darwin.sin(a)))
            if i==0 {path.move(to:pt)} else {path.addLine(to:pt)}
        }
        return path
    }
}

// Tacche della velocità: nessun numero predefinito da 0 a 120.
// Il LED rosso sottostante indica la quota della scala già percorsa.
private struct SpeedScaleTicks: View {
    @Environment(\.colorScheme) private var colorScheme
    let d: CGFloat

    var body: some View {
        Canvas { context, _ in
            drawTicks(into: &context)
        }
        .frame(width: d, height: d)
        .accessibilityHidden(true)
    }

    private func drawTicks(into context: inout GraphicsContext) {
        let outerRadius: CGFloat = d * 0.393
        for index in 0...48 {
            let radians: Double = (146.0 + Double(index) * (248.0 / 48.0)) * .pi / 180.0
            let isMajor = index.isMultiple(of: 8)
            let isMedium = index.isMultiple(of: 4)
            let length: CGFloat = isMajor ? d * 0.030 : (isMedium ? d * 0.021 : d * 0.013)
            let innerRadius: CGFloat = outerRadius - length
            let cosAngle: CGFloat = CGFloat(Darwin.cos(radians))
            let sinAngle: CGFloat = CGFloat(Darwin.sin(radians))
            let from = CGPoint(x: d / 2 + cosAngle * innerRadius,
                               y: d / 2 + sinAngle * innerRadius)
            let to = CGPoint(x: d / 2 + cosAngle * outerRadius,
                             y: d / 2 + sinAngle * outerRadius)
            var tick = Path()
            tick.move(to: from)
            tick.addLine(to: to)
            let color = colorScheme == .light
                ? Color(white: 0.22).opacity(isMajor ? 1.0 : 0.72)
                : Color.white.opacity(isMajor ? 1.0 : 0.77)
            let thickness: CGFloat = isMajor ? d * 0.005 : d * 0.0022
            context.stroke(tick, with: .color(color),
                           style: StrokeStyle(lineWidth: thickness, lineCap: .round))
        }
    }
}

/// Stream LED ARANCIONE progressivo: accesa solo quando esiste una misura GPS valida.
/// L'arco è posto all'interno delle tacche bianche, sotto le due corone segmentate.
/// Il punto luminoso segue la punta effettiva dell'arco; a 0 km/h resta spento.
// Il LED segue la velocità GPS ma la scelta del colore arriva da
// Core Motion oppure dai watt JK reali, mai dai delta velocità GPS.
private struct SpeedLEDStream: View {
    let d: CGFloat
    let speed: Double?
    let powerFlow: EcoPowerFlow
    let usesBMS: Bool
    @AppStorage("ecojumbo.bars.vehicleSpeedMaxKmh") private var vehicleSpeedMaxKmh = 120.0
    @AppStorage("ecojumbo.bars.speedColorThresholdKmh") private var speedColorThresholdKmh = 80.0
    @AppStorage("ecojumbo.bars.speedLimitColorEnabled") private var speedLimitColorEnabled = true

    private var colorRole: Int {
        switch powerFlow {
        case .incoming: return usesBMS ? 9 : 14  // BMS in / inerzia decel
        case .outgoing: return usesBMS ? 8 : 18  // BMS out / inerzia accel
        case .neutral:
            if speedLimitColorEnabled, let speed, speed.isFinite,
               speed >= min(max(30, vehicleSpeedMaxKmh), max(10, speedColorThresholdKmh)) {
                return 17
            }
            return 10
        }
    }

    private var ledColor: Color {
        switch colorRole {
        case 9: return CockpitTheme.recoveryRingAccent
        case 8: return CockpitTheme.dischargeAccent
        case 14: return CockpitTheme.decelerationAccent   // azzurro
        case 18: return CockpitTheme.accelerationAccent   // arancione
        case 17: return CockpitTheme.speedLimitAccent
        default: return CockpitTheme.speedLEDAccent
        }
    }
    private var illumination: Double {
        CockpitTheme.glowForRole(colorRole)
    }

    private var progress: Double? {
        guard let speed, speed.isFinite, speed >= 0 else { return nil }
        return min(1, max(0, speed / max(30, vehicleSpeedMaxKmh)))
    }

    var body: some View {
        ZStack {
            // Anima inerte: si vede la forma della pista ma NON un valore simulato.
            GaugeArc(start: 146, end: 394)
                .stroke(Color(red: 0.28, green: 0.11, blue: 0.02).opacity(0.28),
                        style: StrokeStyle(lineWidth: d * 0.009, lineCap: .round))
                .frame(width: d * 0.722, height: d * 0.722)
            if let progress, progress > 0 {
                GaugeArc(start: 146, end: 394, fraction: progress)
                    .stroke(ledColor.opacity(0.80 * illumination),
                            style: StrokeStyle(lineWidth: GPSInnerLED.haloWidth(d), lineCap: .round))
                    .blur(radius: GPSInnerLED.haloBlur(d))
                    .frame(width: d * 0.722, height: d * 0.722)
                GaugeArc(start: 146, end: 394, fraction: progress)
                    .stroke(ledColor, style: StrokeStyle(lineWidth: GPSInnerLED.coreWidth(d), lineCap: .round))
                    .shadow(color: ledColor.opacity(0.94 * illumination),
                            radius: GPSInnerLED.outerBlur(d))
                    .frame(width: d * 0.722, height: d * 0.722)
                GaugeArc(start: 146, end: 394, fraction: progress)
                    .stroke(Color.white.opacity(0.65),
                            style: StrokeStyle(lineWidth: GPSInnerLED.highlightWidth(d), lineCap: .round))
                    .frame(width: d * 0.722, height: d * 0.722)
                let angle = (146 + 248 * progress) * Double.pi / 180
                let radius = d * 0.361
                let endPoint = CGPoint(x: d/2 + radius * CGFloat(Darwin.cos(angle)),
                                       y: d/2 + radius * CGFloat(Darwin.sin(angle)))
                Circle()
                    .fill(.white)
                    .frame(width: d * 0.020, height: d * 0.020)
                    .shadow(color: ledColor.opacity(illumination), radius: d * 0.027)
                    .shadow(color: ledColor.opacity(0.95 * illumination), radius: d * 0.014)
                    .position(endPoint)
            }
        }
        .frame(width: d, height: d)
        .animation(.easeInOut(duration: 0.38), value: progress)
        .accessibilityLabel(progress.map {
            "LED velocità: \(Int(($0 * 100).rounded()))%, fonte potenza \(powerFlow == .incoming ? "ingresso" : (powerFlow == .outgoing ? "uscita" : "neutra"))"
        } ?? "GPS non disponibile")
    }
}

private struct SegmentedGaugeBar: View {
    let d: CGFloat
    let fraction: Double?
    let start: Double
    let end: Double
    let count: Int
    let radiusFactor: CGFloat
    let activeColor: Color
    let idleColor: Color

    var body: some View {
        Canvas { context, _ in
            drawSegments(into: &context)
        }
        .frame(width: d, height: d)
        .animation(.easeOut(duration: 0.40), value: fraction)
        .accessibilityHidden(true)
    }

    private func drawSegments(into context: inout GraphicsContext) {
        guard count > 0 else { return }
        let radius: CGFloat = d * radiusFactor
        let stepAngle: Double = (end - start) / Double(count)
        let thickness: CGFloat = d * 0.017
        for index in 0..<count {
            let firstAngle: Double = (start + Double(index) * stepAngle + 0.40) * .pi / 180
            let lastAngle: Double = (start + Double(index + 1) * stepAngle - 0.40) * .pi / 180
            var segment = Path()
            for pointIndex in 0...5 {
                let angle = firstAngle + (lastAngle - firstAngle) * Double(pointIndex) / 5.0
                let cosAngle = CGFloat(Darwin.cos(angle))
                let sinAngle = CGFloat(Darwin.sin(angle))
                let point = CGPoint(x: d / 2 + radius * cosAngle,
                                    y: d / 2 + radius * sinAngle)
                if pointIndex == 0 { segment.move(to: point) }
                else { segment.addLine(to: point) }
            }
            let progress: Double = Double(index) / Double(count)
            let active = fraction.map { progress < $0 } ?? false
            let color = active ? activeColor : idleColor
            context.stroke(segment, with: .color(color),
                           style: StrokeStyle(lineWidth: thickness, lineCap: .butt))
        }
    }
}

// Cifre velocità disegnate con Text SwiftUI standard, piene e arancioni.
// Scala strumentazione e corona a elementi discreti, non una immagine fissa.
// La lettura numerica arancione proviene esclusivamente da velocità GPS reale.
private struct OpenSpeedCluster: View {
    @Environment(\.colorScheme) private var colorScheme
    let speed: Double?
    let incomingPower: Double?
    let outgoingPower: Double?
    let theme: CockpitTheme
    // L'ODO compare solo quando richiesto dal cockpit GPS; il flusso di
    // velocità e i parametri Core Location rimangono invariati.
    var showsOdometer: Bool = false
    var odometerKm: Double? = nil
    // La Home mantiene i kW nel quadrante; nel cockpit GPS sono disegnati
    // separatamente dalla maschera del ponte, così restano leggibili.
    var showsPowerReadings: Bool = true
    var showsCircularPowerGauges: Bool = true // La Home conserva le corone.
    var maximizesGPSSpeedScale: Bool = false // Solo GPS, senza alterare la Home.
    var powerFlow: EcoPowerFlow = .neutral
    var powerFlowUsesBMS: Bool = false
    private var outerDiameterFactor: CGFloat {
        maximizesGPSSpeedScale ? GPSDialLayout.outerProfileDiameterFactor : 0.986
    }
    private var carbonDiameterFactor: CGFloat {
        maximizesGPSSpeedScale ? GPSDialLayout.carbonProfileDiameterFactor : 0.982
    }
    // Layout unico per Home e GPS. Freccia visibile solo se la rotta è attiva.
    var navigationArrow: String? = nil
    var navigationInstruction: String? = nil
    var navigationDistance: String? = nil
    var showsCANRPM = false
    var canRPM: Double? = nil
    var speedSource = "GPS"

    private var maneuverColor: Color {
        guard let navigationArrow else { return .white }
        if navigationArrow.contains("right") { return CockpitTheme.turnRightAccent }
        if navigationArrow.contains("left") { return CockpitTheme.turnLeftAccent }
        return .white
    }

    private func magnitude(_ input: Double, limit: Double) -> Double {
        Swift.max(0, Swift.min(1, abs(input) / limit))
    }

    var body: some View {
        GeometryReader { geo in
            let d = min(geo.size.width, geo.size.height)
            // Corrente positiva: ingresso; corrente negativa: uscita.
            // Entrambi gli strumenti mostrano solo dati reali del JK BMS.
            let outputFill = outgoingPower.map { magnitude($0, limit: 13_000) }
            let inputFill = incomingPower.map { magnitude($0, limit: 13_000) }
            ZStack {
                // Il carbonio chiude completamente il quadrante sopra le ali sottostanti.
                // In modalità diurna il fondo si fonde nel cockpit: non
                // compare il disco bianco pieno sopra mappa o pannelli.
                if colorScheme == .light {
                    Circle()
                        .fill(Color(red: 0.94, green: 0.96, blue: 0.985).opacity(0.95))
                        .frame(width: d * outerDiameterFactor, height: d * outerDiameterFactor)
                        .mask(RadialGradient(stops: [
                            .init(color: .white, location: 0),
                            .init(color: .white, location: 0.77),
                            .init(color: .white.opacity(0.58), location: 0.91),
                            .init(color: .clear, location: 1)
                        ], center: .center, startRadius: 0, endRadius: d * outerDiameterFactor / 2))
                } else {
                    Circle()
                        .fill(theme.backdrop)
                        .frame(width: d * outerDiameterFactor, height: d * outerDiameterFactor)
                        .shadow(color: .black.opacity(0.88), radius: d * 0.025)
                }
                Circle()
                    .fill(RadialGradient(colors: colorScheme == .light
                        ? [Color(white: 0.85).opacity(0.20), .clear, Color(white: 0.72).opacity(0.11)]
                        : [.black.opacity(0.36), .clear, .black.opacity(0.55)], center: .center,
                                         startRadius: d * 0.06, endRadius: d * 0.49))
                    .frame(width: d * (outerDiameterFactor - 0.006),
                           height: d * (outerDiameterFactor - 0.006))
                    .opacity(colorScheme == .light ? 0 : 1)

                // Scale di potenza circolari: solo nella Home.
                if showsCircularPowerGauges {
                // Le due scale hanno un'anima grigia per tutta la corsa; solo dati REALI
                // attivano segmenti luminosi e colorati (mai valori inventati).
                SegmentedGaugeBar(d: d, fraction: outputFill,
                                  start: 149, end: 391, count: 64, radiusFactor: 0.469,
                                  activeColor: CockpitTheme.dischargeAccent,
                                  idleColor: CockpitTheme.dischargeAccent.opacity(0.22))
                    .shadow(color: CockpitTheme.dischargeAccent.opacity(
                                (outputFill == nil ? 0.04 : 0.72) * CockpitTheme.glowForRole(8)),
                            radius: d * 0.014)
                SegmentedGaugeBar(d: d, fraction: inputFill,
                                  start: 149, end: 391, count: 64, radiusFactor: 0.427,
                                  activeColor: CockpitTheme.recoveryRingAccent,
                                  idleColor: CockpitTheme.recoveryRingAccent.opacity(0.20))
                    .shadow(color: CockpitTheme.recoveryRingAccent.opacity(
                                (inputFill == nil ? 0.02 : 0.48) * CockpitTheme.glowForRole(9)),
                            radius: d * 0.011)

                }
                // La striscia LED arancione della velocità richiede GPS valido.
                if maximizesGPSSpeedScale {
                    SpeedLEDStream(d: d, speed: speed, powerFlow: powerFlow,
                                   usesBMS: powerFlowUsesBMS)
                        .scaleEffect(GPSDialLayout.speedScaleMagnification)
                    SpeedScaleTicks(d: d)
                        .scaleEffect(GPSDialLayout.speedScaleMagnification)
                } else {
                    SpeedLEDStream(d: d, speed: speed, powerFlow: powerFlow,
                                   usesBMS: powerFlowUsesBMS)
                    SpeedScaleTicks(d: d)
                }

                // 109: nuovo anello interno, concentrico e più piccolo del
                // neon GPS; il testo velocità rimane sopra ed è leggibile.
                if maximizesGPSSpeedScale {
                    GPSLuminousCircleStroke(color: theme.innerRingColor,
                        diameter: GPSDialLayout.innerRingDiameter(for: d),
                        stroke: GPSDialLayout.innerRingStroke(for: d),
                        glowIntensity: theme.glow(for: 22))
                }

                // Stessa strumentazione nella Home e nella mappa.
                // La freccia bianca occupa la zona superiore, lontana dalle
                // cifre; nessun pannello testuale e nessuna scritta GPS.
                if let navigationArrow {
                    // Ripristino dei simboli SF (35): frecce chiare e
                    // riconoscibili, ma ridotte per non coprire le tacche.
                    Image(systemName: navigationArrow)
                        .symbolRenderingMode(.monochrome)
                        .font(.system(size: d * 0.124, weight: .semibold))
                        .foregroundStyle(maneuverColor)
                        .shadow(color: colorScheme == .light
                                ? .black.opacity(0.78) : .black.opacity(0.42),
                                radius: colorScheme == .light ? 2.8 : 1.4)
                        .frame(width: d * 0.205, height: d * 0.142)
                        .position(x: d * 0.5, y: d * 0.241)
                        .accessibilityLabel(navigationInstruction ?? "Prossima manovra")
                    if let navigationDistance {
                        Text(navigationDistance)
                            .font(.system(size: d * 0.030, weight: .semibold))
                            .monospacedDigit()
                            .foregroundStyle(maneuverColor)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                            .frame(width: d * 0.25, height: d * 0.036)
                            .position(x: d * 0.50, y: d * 0.329)
                            .accessibilityLabel("Distanza alla prossima manovra: \(navigationDistance)")
                    }
                }

                // Cifre GPS Arial Bold, con ombra inferiore per il contrasto in day mode.
                Group {
                    if let speed {
                        Text(String(Int(speed.rounded())))
                            // Arial Bold (nome PostScript iOS): solo le cifre
                            // della velocità; scalatura e colore invariati.
                            .font(.custom("Arial-BoldMT", size: d * 0.275))
                            .monospacedDigit()
                            .foregroundStyle(CockpitTheme.speedDigitsAccent)
                            // Il colore del tema resta invariato: ombre applicate solo alle
                            // cifre, non al loro frame, e disattivate in dark mode.
                            .shadow(color: colorScheme == .light ? .black.opacity(0.58) : .clear,
                                    radius: d * 0.008, x: 0, y: d * 0.007)
                            .shadow(color: colorScheme == .light ? .black.opacity(0.34) : .clear,
                                    radius: d * 0.015, x: 0, y: d * 0.012)
                            .lineLimit(1)
                            .minimumScaleFactor(0.65)
                            .frame(width: d * 0.60, height: d * 0.285)
                            .accessibilityLabel("Velocità \(speedSource): \(Int(speed.rounded())) chilometri orari")
                    } else {
                        Text("—")
                            .font(.system(size: d * 0.22, weight: .light))
                            .foregroundStyle(colorScheme == .light
                                             ? Color(white: 0.25) : .white.opacity(0.90))
                            .frame(width: d * 0.60, height: d * 0.285)
                            .accessibilityLabel("GPS non disponibile")
                    }
                }
                .position(x: d * 0.5, y: d * 0.495)

                if showsCANRPM {
                    Text(canRPM.map { String(format: "%.0f RPM", abs($0)) } ?? "— RPM")
                        .font(.system(size: d * 0.033, weight: .medium))
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                        .position(x: d * 0.50, y: d * 0.632)
                        .accessibilityLabel("Giri ruota stimati")
                }

                // Chilometraggio TOTALE persistente, distinto dal Trip.
                // Si trova all'interno del quadrante, subito sopra "km/h".
                if showsOdometer {
                    Text(odometerKm.map { String(format: "ODO %.0f km", $0) }
                         ?? "ODO — km")
                        .font(.system(size: d * 0.027, weight: .semibold,
                                      design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(colorScheme == .light
                                         ? Color(white: 0.29) : .white.opacity(0.78))
                        .lineLimit(1)
                        .minimumScaleFactor(0.70)
                        .frame(width: d * 0.48, height: d * 0.055)
                        .position(x: d * 0.50, y: d * 0.690)
                        .accessibilityLabel("Chilometraggio totale")
                }

                Text("km/h")
                    .font(.system(size: d * 0.047, weight: .medium))
                    .foregroundStyle(colorScheme == .light
                                     ? Color(white: 0.24) : .white.opacity(0.85))
                    .frame(width: d * 0.20, height: d * 0.065)
                    .position(x: d * 0.5, y: d * 0.755)

                if showsPowerReadings {
                    CockpitPowerReadings(d: d, incomingPower: incomingPower,
                                         outgoingPower: outgoingPower)
                }
            }
            .frame(width: d, height: d)
        }
        .accessibilityElement(children: .contain)
    }
}



// La Home mantiene le due letture storiche; il cockpit GPS usa un unico kW.
// Entrambe le viste sono sovrapposte dopo il ritaglio del proprio quadrante.
private struct CockpitPowerReadings: View {
    @Environment(\.colorScheme) private var colorScheme
    let d: CGFloat
    let incomingPower: Double?
    let outgoingPower: Double?

    var body: some View {
        HStack(spacing: 0) {
            Text(incomingPower.map { String(format: "%.2f kW", $0 / 1000) } ?? "— kW")
                .foregroundStyle(CockpitTheme.regenAccent)
                .frame(maxWidth: .infinity)
                .accessibilityLabel("Potenza in ingresso alla batteria")
            Rectangle().fill(colorScheme == .light ? Color(white: 0.34) : .white.opacity(0.70))
                .frame(width: 1, height: d * 0.086)
            Text(outgoingPower.map { String(format: "%.2f kW", $0 / 1000) } ?? "— kW")
                .foregroundStyle(CockpitTheme.dischargeAccent)
                .frame(maxWidth: .infinity)
                .accessibilityLabel("Potenza erogata dalla batteria")
        }
        .font(.system(size: d * 0.066, weight: .semibold))
        .monospacedDigit()
        .lineLimit(1)
        .minimumScaleFactor(0.45)
        .frame(width: d * 0.66, height: d * 0.13)
        .position(x: d * 0.50, y: d * 0.889)
        .frame(width: d, height: d)
    }
}

// Nel cockpit GPS mostriamo una sola potenza netta, positiva in erogazione
// e negativa in rigenerazione, senza alterare le due letture della Home.
private struct GPSCockpitPowerReading: View {
    @Environment(\.colorScheme) private var colorScheme
    let d: CGFloat
    let powerWatts: Double?
    var inertialFlow: EcoPowerFlow? = nil

    private var powerKW: Double? {
        guard let powerWatts, powerWatts.isFinite else { return nil }
        return powerWatts / 1_000.0
    }

    private var readingColor: Color {
        if let inertialFlow {
            switch inertialFlow {
            case .incoming: return CockpitTheme.decelerationAccent
            case .outgoing: return CockpitTheme.accelerationAccent
            case .neutral: return colorScheme == .light ? Color(white: 0.28) : .white.opacity(0.85)
            }
        }
        guard let powerKW else {
            return colorScheme == .light ? Color(white: 0.28) : .white.opacity(0.85)
        }
        if powerKW > 0 { return CockpitTheme.dischargeAccent }
        if powerKW < 0 { return CockpitTheme.regenAccent }
        return colorScheme == .light ? Color(white: 0.28) : .white.opacity(0.85)
    }

    // Modalità Universale: SOLO simboli, senza scritte nel ponte.
    // .incoming è decelerazione, .outgoing accelerazione; .neutral è inerzia.
    private var inertialSymbol: String? {
        guard let inertialFlow else { return nil }
        switch inertialFlow {
        case .incoming: return "arrow.down"
        case .outgoing: return "arrow.up"
        case .neutral: return "minus"
        }
    }

    private var readingText: String {
        powerKW.map { String(format: "%.2f kW", $0) } ?? "— kW"
    }

    private var movementAccessibilityValue: String {
        guard let inertialFlow else { return readingText }
        switch inertialFlow {
        case .incoming: return "Decelerazione"
        case .outgoing: return "Accelerazione"
        case .neutral: return "Inerzia"
        }
    }

    var body: some View {
        Group {
            if let inertialSymbol {
                Image(systemName: inertialSymbol)
                    .font(.system(size: d * 0.089, weight: .bold))
                    .symbolRenderingMode(.monochrome)
            } else {
                Text(readingText)
                    .font(.system(size: d * 0.066, weight: .semibold))
                    .monospacedDigit()
            }
        }
        .foregroundStyle(readingColor)
        .lineLimit(1)
        .minimumScaleFactor(0.45)
        .frame(width: d * 0.66, height: d * 0.13)
        .position(x: d * 0.50, y: d * 0.889)
        .frame(width: d, height: d)
        .accessibilityLabel(inertialFlow == nil
            ? "Potenza netta istantanea" : "Movimento inerziale, non potenza in kilowatt")
        .accessibilityValue(movementAccessibilityValue)
    }
}

// Calcola la posizione più a sinistra possibile senza tagliare il
// quadrante e conservando una zona di rispetto per orario/Dynamic Island.
// Build 69: uno stesso spessore misurabile per le linee top bar e ponte.
private enum GPSContourStroke {
    static func width(height h: CGFloat) -> CGFloat { max(1.4, h * 0.003) }
}

// Costanti LED storiche, non più applicate ai tre contorni GPS.
private enum GPSInnerLED {
    // Stesse proporzioni dell'arco SpeedLEDStream: 0.034, 0.027,
    // 0.015, 0.010, riflesso bianco 0.003 (non le barre BMS).
    static func haloWidth(_ size: CGFloat) -> CGFloat { size * 0.042 }
    static func haloBlur(_ size: CGFloat) -> CGFloat { size * 0.027 }
    static func coreWidth(_ size: CGFloat) -> CGFloat { size * 0.0195 }
    static func coreBlur(_ size: CGFloat) -> CGFloat { max(0.5, size * 0.002) }
    static func highlightWidth(_ size: CGFloat) -> CGFloat { size * 0.004 }
    static func outerBlur(_ size: CGFloat) -> CGFloat { size * 0.012 }
    static func outerOpacity(_ intensity: Double) -> Double {
        min(1, max(0, intensity)) * 0.94
    }
}

// Build 70: nessuna superficie a sfumatura colorata sopra la top bar o sotto il ponte.
private enum GPSDialLayout {
    // Build 93: cerchio metallico GPS più piccolo del 10%; scala km/h ampliata.
    static let metalRingDiameterFactor: CGFloat = 0.965 * 0.90
    // Build 94: il disco NERO esterno del solo cockpit GPS si riduce
    // dello stesso 10% dell'anello metallico. La Home non viene alterata.
    static let outerProfileDiameterFactor: CGFloat = 0.986 * 0.90
    static let carbonProfileDiameterFactor: CGFloat = 0.982 * 0.90
    static let speedScaleMagnification: CGFloat = 1.08
    // Build 111: 3 pt di distanza fra il bordo interno del nucleo LED
    // velocità (già ingrandito 1,08×) e il bordo esterno dell'anello.
    static func innerRingStroke(for d: CGFloat) -> CGFloat { max(1.9, d * 0.0050) }
    static func innerRingDiameter(for d: CGFloat) -> CGFloat {
        let ledInnerRadius = (d * 0.722 * speedScaleMagnification
            - GPSInnerLED.coreWidth(d) * speedScaleMagnification) / 2
        return max(1, 2 * (ledInnerRadius - 3 - innerRingStroke(for: d) / 2))
    }
    // Build 95: anello sopra top bar, ma fuori dal disco nero. La mappa
    // si arresta esattamente 2 punti oltre il bordo ESTERNO dell'anello.
    static let mapToDialClearance: CGFloat = 2

    static func concentricRingRadius(for d: CGFloat) -> CGFloat {
        d * outerProfileDiameterFactor / 2 + 1.5
    }
    // Build 103: linea al neon visibile ~70% più corposa, anche a 0 km/h.
    static func concentricRingStroke(for d: CGFloat) -> CGFloat {
        max(2.4, min(4.2, d * 0.0051))
    }
    // Build 101: dopo la rimozione del cerchio aggiuntivo la mappa
    // torna a 2pt dal SOLO anello concentrico rimasto.
    static func mapExclusionRadius(for d: CGFloat) -> CGFloat {
        concentricRingRadius(for: d) + concentricRingStroke(for: d) / 2
            + mapToDialClearance
    }

    static func size(width: CGFloat, height: CGFloat) -> CGFloat {
        min(height * 0.965, width * 0.55)
    }
    static func centerX(width: CGFloat, height: CGFloat) -> CGFloat {
        let d = size(width: width, height: height)
        return max(d * 0.51 + width * 0.010, width * 0.168 + d * 0.30)
    }
}

// Anello esterno luminoso del tachimetro GPS. Il segmento inferiore
// scompare progressivamente prima dei raccordi A/kW: nessun incrocio.
// Build 66: anello grigio metallico, concentrico e più piccolo dell'arancio.
// La sfumatura inferiore lo fa terminare prima della sezione kW.
// Build 75: identici colore, spessore e scostamento tra il metallo del
// cerchio GPS e la linea secondaria sotto la top bar.
private enum GPSMetalContourStyle {
    static func gradient(for colorScheme: ColorScheme) -> LinearGradient {
        LinearGradient(stops: [
            .init(color: Color(white: colorScheme == .light ? 0.40 : 0.89),
                  location: 0),
            .init(color: Color(white: colorScheme == .light ? 0.51 : 0.73),
                  location: 0.42),
            .init(color: Color(white: colorScheme == .light ? 0.58 : 0.55),
                  location: 0.72),
            .init(color: Color(white: 0.40), location: 1)
        ], startPoint: .top, endPoint: .bottom)
    }

    static func strokeWidth(for dialSize: CGFloat) -> CGFloat {
        max(1.5, dialSize * 0.0035)
    }

    static func inset(for dialSize: CGFloat) -> CGFloat {
        // I diametri del neon arancio e del cerchio metallico sono 0.992 e 0.965.
        dialSize * (0.992 - 0.965) / 2
    }
}

private struct GPSMetalInnerRing: View {
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        GeometryReader { geo in
            let d = min(geo.size.width, geo.size.height)
            Circle()
                .stroke(GPSMetalContourStyle.gradient(for: colorScheme),
                        style: StrokeStyle(lineWidth: GPSMetalContourStyle.strokeWidth(for: d)))
                .frame(width: d * GPSDialLayout.metalRingDiameterFactor,
                       height: d * GPSDialLayout.metalRingDiameterFactor)
                .frame(width: d, height: d)
                .mask(LinearGradient(stops: [
                    .init(color: .white, location: 0),
                    .init(color: .white, location: 0.63),
                    .init(color: .white.opacity(0.73), location: 0.70),
                    .init(color: .clear, location: 0.80)
                ], startPoint: .top, endPoint: .bottom))
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

// Build 100: gli anelli tematici ricevono un nucleo nitido e due
// aloni luminosi. L'intensità usa il cursore Bagliore del tema.
private struct GPSLuminousCircleStroke: View {
    let color: Color
    let diameter: CGFloat
    let stroke: CGFloat
    let glowIntensity: Double

    var body: some View {
        let intensity = min(1, max(0, glowIntensity))
        ZStack {
            Circle()
                .stroke(color.opacity(0.42 * intensity),
                        lineWidth: stroke * 4.0)
                .blur(radius: max(2, stroke * 2.8))
            Circle()
                .stroke(color.opacity(0.62 * intensity),
                        lineWidth: stroke * 2.1)
                .blur(radius: max(1.5, stroke * 1.3))
            Circle()
                .stroke(color, style: StrokeStyle(lineWidth: stroke,
                                                 lineCap: .round))
                .shadow(color: color.opacity(0.75 * intensity),
                        radius: max(2, stroke * 1.8))
        }
        .frame(width: diameter, height: diameter)
    }
}

// Il primo anello (ruolo tema 21) resta alla sua posizione e ora
// emette luce oltre al colore. Il ponte maschera anche il bagliore.
private struct GPSConcentricAccentRing: View {
    let color: Color
    let glowIntensity: Double
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let d = GPSDialLayout.size(width: w, height: h)
            let radius = GPSDialLayout.concentricRingRadius(for: d)
            GPSLuminousCircleStroke(
                color: color, diameter: radius * 2,
                stroke: GPSDialLayout.concentricRingStroke(for: d),
                glowIntensity: glowIntensity)
                .position(x: GPSDialLayout.centerX(width: w, height: h),
                          y: h * 0.494)
                .mask(GPSBridgeUpperMask())
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

// Build 87: corona LED tachimetro GPS rimossa; l'anello grigio resta.

// Build 86 — ponte GPS con tratto superiore ridotto del 40%, centrato sul kW unico.
// Due raccordi con lo stesso raggio della top bar; terminali dritti, lontani
// dal testo e dai pulsanti di navigazione. Mai sovrapporre il disco del tachimetro.
// Stessa inclinazione fisica dei fianchi della Home standard
// (ContinuousLowerLine), adattata alla posizione del quadrante GPS.
private enum GPSLowerLineGeometry {
    static func points(in rect: CGRect) -> [CGPoint] {
        let w = rect.width
        let h = rect.height
        let d = GPSDialLayout.size(width: w, height: h)
        let center = GPSDialLayout.centerX(width: w, height: h)
        // Ponte raccolto sotto il quadrante: fianchi più corti e stessa
        // pendenza di riferimento della Home, raggio circolare invariato.
        let textTop = h * 0.494 + d * (0.889 - 0.50 - 0.065)
        let topY = min(h * 0.790, textTop - max(12, h * 0.014))
        let footY = h * 0.937
        let topHalfWidth = d * 0.195
        let leftTopX = center - topHalfWidth
        let controlsHeight = max(51, min(83, h * 0.105))
        let controlSide = min(controlsHeight * 0.96, w * 0.059, w * 0.052)
        let buttonStart = w - max(12, w * 0.018) - 8 * controlSide - 7 * w * 0.008
        let standardFootX: CGFloat = 0.323
        let standardHorizontalRun = w * (0.385 - standardFootX)
        let standardVerticalRun = h * (0.985 - 0.790)
        let idealRun = standardHorizontalRun * ((footY - topY) / standardVerticalRun)
        let maxRightFoot = buttonStart - max(9, w * 0.012)
        // Riduci soltanto la larghezza del ponte sui display stretti:
        // mantieni la stessa pendenza del fianco e non toccare il dock.
        let rightTopX = min(center + topHalfWidth, maxRightFoot - idealRun)
        let run = min(idealRun, max(0, maxRightFoot - rightTopX))
        return [
            CGPoint(x: leftTopX - run, y: footY),
            CGPoint(x: leftTopX, y: topY),
            CGPoint(x: rightTopX, y: topY),
            CGPoint(x: rightTopX + run, y: footY)
        ]
    }

    // Spazio massimo simmetrico rispetto al centro del tachimetro fra i
    // piedi reali del ponte: la barra ingrandita non invade mai i fianchi.
    static func powerBarMaxWidth(in size: CGSize) -> CGFloat {
        let rect = CGRect(origin: .zero, size: size)
        let ends = points(in: rect)
        let center = GPSDialLayout.centerX(width: size.width, height: size.height)
        let d = GPSDialLayout.size(width: size.width, height: size.height)
        let safety = max(6, d * 0.014)
        let halfSpace = min(center - ends[0].x, ends[3].x - center) - safety
        return max(1, 2 * halfSpace)
    }
}

private struct GPSLowerContour: Shape {
    func path(in rect: CGRect) -> Path {
        CockpitContourGeometry.roundedPath(
            points: GPSLowerLineGeometry.points(in: rect),
            corners: [1, 2],
            radius: CockpitContourGeometry.cornerRadius(in: rect.size)
        )
    }
}

private struct GPSLowerShade: Shape {
    func path(in rect: CGRect) -> Path {
        let points = GPSLowerLineGeometry.points(in: rect)
        var shape = GPSLowerContour().path(in: rect)
        if let leftFoot = points.first, let rightFoot = points.last {
            shape.addLine(to: CGPoint(x: rightFoot.x, y: rect.height))
            shape.addLine(to: CGPoint(x: leftFoot.x, y: rect.height))
            shape.closeSubpath()
        }
        return shape
    }
}

// Build 76: area SOPRA il ponte kW, costruita sullo stesso tracciato
// arrotondato del bordo luminoso. I tratti oltre i due piedi sono orizzontali;
// nessun frammento del disco, della sua texture o dei due anelli passa sotto.
private struct GPSBridgeUpperMask: Shape {
    func path(in rect: CGRect) -> Path {
        let points = GPSLowerLineGeometry.points(in: rect)
        guard let leftFoot = points.first, let rightFoot = points.last else {
            return Path(rect)
        }
        var upper = GPSLowerContour().path(in: rect)
        upper.addLine(to: CGPoint(x: rect.maxX, y: rightFoot.y))
        upper.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        upper.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        upper.addLine(to: CGPoint(x: rect.minX, y: leftFoot.y))
        upper.closeSubpath()
        return upper
    }
}

// Maschera orizzontale ancorata ai terminali reali del ponte:
// il tratto centrale resta pieno, le due estremità si dissolvono.
private struct GPSLowerTerminalFade: View {
    var body: some View {
        GeometryReader { geo in
            let points = GPSLowerLineGeometry.points(
                in: CGRect(origin: .zero, size: geo.size))
            let leftX = points.first?.x ?? 0
            let rightX = points.last?.x ?? geo.size.width
            let width = max(1, geo.size.width)
            LinearGradient(stops: [
                .init(color: .clear, location: 0),
                .init(color: .white, location: 0.17),
                .init(color: .white, location: 0.83),
                .init(color: .clear, location: 1)
            ], startPoint: UnitPoint(x: leftX / width, y: 0.5),
               endPoint: UnitPoint(x: rightX / width, y: 0.5))
        }
    }
}

// Maschera per confinare il bagliore del ponte verso il testo A/kW.
private struct GPSLowerInteriorMask: Shape {
    func path(in rect: CGRect) -> Path {
        var inside = Path()
        inside.addRect(rect)
        inside.addPath(GPSLowerShade().path(in: rect))
        return inside
    }
}

// Build 87: il ponte mantiene solo il profilo metallico grigio.
private struct GPSLowerGlow: View {
    @Environment(\.colorScheme) private var colorScheme
    let theme: CockpitTheme
    var body: some View {
        GeometryReader { geo in
            let d = GPSDialLayout.size(width: geo.size.width, height: geo.size.height)
            GPSLowerContour()
                .stroke(GPSMetalContourStyle.gradient(for: colorScheme),
                        style: StrokeStyle(lineWidth: GPSMetalContourStyle.strokeWidth(for: d),
                                           lineCap: .round))
                .mask(GPSLowerTerminalFade())
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

// EJ 1.22 — modalità GPS nello STESSO cockpit: tachimetro a sinistra,
// mappa stradale Apple a destra, sette tasti sempre visibili in basso.
// Le misure non sono simulate; la rotta MKDirections resta condivisa.
@MainActor
struct GPSCockpitDashboard: View {
    @EnvironmentObject private var sevcon: EMTSevconReader
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("ecojumbo.can.useGPS") private var canUseGPS = false
    @AppStorage("ecojumbo.can.circumference") private var canCircumference: Double = 0.4862 * Double.pi
    private var isCAN: Bool { vehicleMode == EcoVehicleMode.sevcon.rawValue }
    private var selectedSpeed: Double? { isCAN && !canUseGPS ? sevcon.speed(circumference: canCircumference) : gps.currentSpeed(at: now) }
    @EnvironmentObject private var gps: GPSRideManager
    @EnvironmentObject private var bluetooth: JKBluetoothManager
    @EnvironmentObject private var powerMotion: EcoPowerMotionManager
    @AppStorage("ecojumbo.power.source") private var powerSource = EcoPowerSource.inertia.rawValue
    @AppStorage("ecojumbo.vehicle.mode") private var vehicleMode = EcoVehicleMode.bms.rawValue
    @AppStorage("ecojumbo.vehicle.fullRangeKm") private var fullRangeKm = 0.0
    @State private var confirmFull = false
    @StateObject private var navigation = EcoNavigationStore.shared
    let theme: CockpitTheme
    let now: Date
    let mapEnabled: Bool
    let inclinometerEnabled: Bool
    let musicEnabled: Bool
    @Binding var musicSearchVisible: Bool

    private var maneuverSymbol: String? {
        navigation.isNavigating
            ? GPSManeuverIcon.symbol(for: navigation.guidanceInstruction)
            : nil
    }

    // Scelta sorgente: BMS solo con pacchetto verificato e recente.
    // Se assente o scollegato, il LED usa l'inerzia; non genera watt.
    private func selectedPowerFlow(snapshot: JKSnapshot?, at now: Date) -> EcoPowerFlow {
        if isCAN {
            guard let watts = sevcon.watts else { return .neutral }
            return watts > 30 ? .outgoing : (watts < -30 ? .incoming : .neutral)
        }
        if vehicleMode == EcoVehicleMode.bms.rawValue, let snapshot {
            let watts = snapshot.power
            guard watts.isFinite else { return .neutral }
            if watts > 30 { return .incoming }
            if watts < -30 { return .outgoing }
            return .neutral
        }
        return powerMotion.currentFlow(at: now)
    }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let dialSize = GPSDialLayout.size(width: w, height: h)
            let dialCenterX = GPSDialLayout.centerX(width: w, height: h)
            // Temperatura nel vuoto sinistro indicato a fianco del quadrante,
            // non più schiacciata nella fascia superiore sotto il logo.
            let temperatureX = max(43, w * 0.060)
            let temperatureY = h * 0.235
            let resetSide = max(42, min(58, h * 0.08))
            let resetX = max(resetSide / 2 + max(10, w * 0.008),
                             dialCenterX - dialSize * 0.56)
            let resetY = min(h - resetSide * 0.58, h * 0.840)
            // Telemetria centrata esattamente tra la tangente destra del
            // quadrante GPS e il bordo destro dello schermo. Stesso inset su
            // entrambe le estremità; le card rimangono fuori dal quadrante.
            let panelLeft = EcoCockpitDockGeometry.standardLeft(width: w, height: h)
            let panelWidth = max(1, w - EcoCockpitDockGeometry.rightInset(width: w) - panelLeft)
            // Le card occupano il centro dello spazio tra la top bar e il dock.
            let dockHeight = max(51, min(83, h * 0.105))
            let dockBottom = max(4, h * 0.006)
            let outerMargin = max(8, h * 0.018)
            let cardsTop = h * 0.099 + outerMargin
            let cardsBottom = h - dockBottom - dockHeight - outerMargin
            let cardsHeight = max(1, cardsBottom - cardsTop)
            let cardsCenterY = (cardsTop + cardsBottom) / 2
            // La card inclinometro parte SOTTO il bordo inferiore del metallo:
            // non invade mai il raccordo angolare della top bar.
            let metalLowerEdge = h * 0.099 + GPSMetalContourStyle.inset(for: dialSize)
                + GPSMetalContourStyle.strokeWidth(for: dialSize) / 2
            let inclinometerTopClearance = max(
                18, metalLowerEdge + max(12, h * 0.020) - cardsTop
            )
            let topBarCorners = GPSHorizonSymmetry.corners(width: w, height: h)
            let inclinationCardSlope = (topBarCorners.rightContact.y - topBarCorners.rightKnee.y)
                / max(1, topBarCorners.rightKnee.x - topBarCorners.rightContact.x)
            // Indicatore SOC mappa: intero corpo centrato VERTICALMENTE tra
            // linea arancione della top bar e bordo superiore del dock.
            let railWidth = max(36, min(52, w * 0.037))
            let railTopBound = h * 0.099
            let railBottomBound = h - dockBottom - dockHeight
            let railSafeMargin = max(10, h * 0.020)
            let railHeight = min(max(70, h * 0.615),
                                 max(70, railBottomBound - railTopBound - 2 * railSafeMargin))
            let railCenterY = (railTopBound + railBottomBound) / 2
            let railRightInset = max(9, w * 0.010)
            let live: JKSnapshot? = {
                guard vehicleMode == EcoVehicleMode.bms.rawValue,
                      bluetooth.isConnected, let sample = bluetooth.snapshot,
                      abs(now.timeIntervalSince(sample.date)) < 10 else { return nil }
                return sample
            }()
            let flow = selectedPowerFlow(snapshot: live, at: now)
            let usesBMS = vehicleMode == EcoVehicleMode.bms.rawValue
                && live.map({ $0.power.isFinite }) == true
            ZStack {
                CarbonBackdrop(theme: theme)
                CockpitTopSoftShade()
                    .frame(width: w, height: h)
                    .zIndex(1)

                // Mappa 3D a tutta area, senza riquadro: parte sotto il
                // cruscotto e arriva fino al margine destro, con bordi sfumati.
                if musicEnabled {
                    // Identica superficie MapKit (64% × 95.5%), stessi tre
                    // tagli geometrici e dissolvenza inferiore, nessuna card.
                    EcoMusicCockpitPanel(searchVisible: $musicSearchVisible, theme: theme)
                        .frame(width: w * 0.64, height: h * 0.955)
                        .mask(GPSMapDialClearanceClip()
                            .fill(style: FillStyle(eoFill: true)))
                        .mask(GPSMapTopContourClip())
                        .mask(GPSMapLowerContourClip())
                        .mask(LinearGradient(stops: [
                            .init(color: .white, location: 0),
                            .init(color: .white, location: 0.82),
                            .init(color: .white.opacity(0.70), location: 0.91),
                            .init(color: .clear, location: 1)
                        ], startPoint: .top, endPoint: .bottom))
                        .position(x: w * 0.68, y: h * 0.5225)
                        .zIndex(5)
                } else if mapEnabled {
                    GPSCockpitMap(theme: theme)
                        .frame(width: w * 0.64, height: h * 0.955)
                        .position(x: w * 0.68, y: h * 0.5225)
                        .zIndex(5)

                    if vehicleMode == EcoVehicleMode.bms.rawValue {
                        GPSMapBatteryRail(theme: theme, now: now)
                            .frame(width: railWidth, height: railHeight)
                            .position(x: w - railRightInset - railWidth / 2,
                                      y: railCenterY)
                            .zIndex(29)
                    }
                } else {
                    // Stessa area esatta delle schede telemetria e del grafico DISL.
                    Group {
                        if inclinometerEnabled {
                            GPSInclinationPanel(
                                theme: theme, topLeftSlope: inclinationCardSlope
                            )
                                .padding(.top, inclinometerTopClearance)
                        } else {
                            GPSExpandedReadings(theme: theme, now: now)
                        }
                    }
                        .frame(width: panelWidth, height: cardsHeight)
                        .position(x: panelLeft + panelWidth / 2, y: cardsCenterY)
                        .zIndex(6)
                }

                // Build 90: la superficie resta DIETRO a tachimetro,
                // top bar metallica, telemetria e ponte (difesa aggiuntiva).
                GPSUpperGradientLayer(theme: theme)
                    .frame(width: w, height: h)
                    .zIndex(4)

                GPSHorizonLine(theme: theme)
                    .frame(width: w, height: h)
                    .zIndex(8)

                // Build 71: nessun secondo profilo; disegna unicamente GPSHorizonLine.

                // Disco, tacche, trama carbonio e anelli (arancione e
                // metallico) vengono tagliati TUTTI sul profilo del ponte kW.
                // La maschera segue esattamente le curve di GPSLowerContour.
                ZStack {
                    OpenSpeedCluster(speed: selectedSpeed,
                                     incomingPower: isCAN ? sevcon.watts.map { Swift.max(0, -$0) } : live.map { Swift.max(0, $0.power) },
                                     outgoingPower: isCAN ? sevcon.watts.map { Swift.max(0, $0) } : live.map { Swift.max(0, -$0.power) },
                                     theme: theme,
                                     showsOdometer: true,
                                     odometerKm: gps.hasOdometer ? gps.totalKm : nil,
                                     showsPowerReadings: false,
                                     showsCircularPowerGauges: false,
                                     maximizesGPSSpeedScale: true,
                                     powerFlow: flow,
                                     powerFlowUsesBMS: usesBMS || (isCAN && sevcon.watts != nil),
                                     navigationArrow: maneuverSymbol,
                                     navigationInstruction: navigation.guidanceInstruction,
                                     navigationDistance: navigation.isNavigating &&
                                         navigation.guidanceDistanceMeters != nil
                                         ? navigation.guidanceDistanceLabel : nil,
                                     showsCANRPM: isCAN, canRPM: sevcon.rpm,
                                     speedSource: isCAN && !canUseGPS ? "CAN stimata" : "GPS")
                        .frame(width: dialSize, height: dialSize)
                        .position(x: dialCenterX, y: h * 0.494)
                        .zIndex(25)

                    GPSMetalInnerRing()
                        .frame(width: dialSize, height: dialSize)
                        .position(x: dialCenterX, y: h * 0.494)
                        .zIndex(26)

                }
                .frame(width: w, height: h)
                .mask(GPSBridgeUpperMask())
                .zIndex(25)

                // Anello tematico davanti alla top bar (z8) e alla
                // cartografia (z5), ma sotto al ponte kW (z28).
                GPSConcentricAccentRing(color: theme.concentricRingColor,
                                        glowIntensity: theme.glow(for: 21))
                    .frame(width: w, height: h)
                    .zIndex(27)


                // Il solo ponte luminoso si disegna sopra il ritaglio;
                // nessun riempimento o cerchio è visibile al di sotto.
                GPSLowerGlow(theme: theme)
                    .frame(width: w, height: h)
                    .allowsHitTesting(false)
                    .zIndex(28)

                // BMS: un solo kW reale. Universale: frecce su/giù o trattino inerziale, mai watt.
                // La misura JK ha segno opposto alla
                // convenzione visualizzata (positivo = erogazione, negativo = recupero).
                GPSCockpitPowerReading(d: dialSize,
                                       powerWatts: isCAN ? sevcon.watts : live.map { -$0.power },
                                       inertialFlow: vehicleMode == EcoVehicleMode.universal.rawValue
                                           ? flow : nil)
                    .position(x: dialCenterX, y: h * 0.494)
                    .zIndex(29)

                // 108: sotto il ponte rimane soltanto il numero kW.
                // Build 103: solo testo reale, senza pill, in prossimità
                // del riferimento indaco (lato sinistro, sotto il logo).
                EcoOutsideTemperature(now: now, plain: true)
                    .frame(width: max(83, w * 0.075), height: 48)
                    .position(x: temperatureX, y: temperatureY)
                    .zIndex(37)

                // Il tasto Pieno rimane raggiungibile anche con Mappa/Musica:
                // nessuna stima finché non è configurata e confermata.
                if vehicleMode == EcoVehicleMode.universal.rawValue {
                    Button {
                        confirmFull = true
                    } label: {
                        VStack(spacing: 2) {
                            Image(systemName: "fuelpump.fill")
                                .font(.system(size: resetSide * 0.36, weight: .medium))
                            Text("Pieno")
                                .font(.system(size: 9, weight: .semibold))
                        }
                        .foregroundStyle(theme.accent)
                        .frame(width: resetSide, height: resetSide)
                        .background(.black.opacity(0.78), in: Circle())
                        .overlay(Circle().stroke(theme.accent.opacity(0.72), lineWidth: 1))
                        .contentShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .disabled(!(10...2500).contains(fullRangeKm))
                    .accessibilityLabel("Registra pieno carburante")
                    .accessibilityHint(fullRangeKm >= 10
                        ? "Conferma il rifornimento e azzera la distanza stimata dal pieno"
                        : "Configura prima l'autonomia con un pieno nelle Impostazioni")
                    .position(x: resetX, y: resetY - resetSide * 1.30)
                    .zIndex(38)
                }

                if vehicleMode != EcoVehicleMode.universal.rawValue {
                    Button {
                        canUseGPS.toggle()
                    } label: {
                        Text(isCAN && !canUseGPS ? "CAN" : "GPS")
                            .font(.system(size: resetSide * 0.24, weight: .semibold))
                            .foregroundStyle(colorScheme == .light ? Color(white: 0.20) : .white.opacity(0.93))
                            .frame(width: resetSide, height: resetSide)
                            .background(colorScheme == .light ? Color.white.opacity(0.88) : Color.black.opacity(0.78), in: Circle())
                            .overlay(Circle().stroke(theme.accent.opacity(0.72), lineWidth: 1.2))
                    }
                    .buttonStyle(.plain)
                    .disabled(!isCAN)
                    .opacity(isCAN ? 1 : 0.45)
                    .accessibilityLabel("Sorgente velocità: " + (isCAN && !canUseGPS ? "CAN stimata" : "GPS"))
                    .position(x: resetX, y: resetY - resetSide * 1.30)
                    .zIndex(38)
                }

                if isCAN {
                    Button { confirmFull = true } label: {
                        Text("PIENO")
                            .font(.system(size: resetSide * 0.22, weight: .semibold))
                            .foregroundStyle(Color.white)
                            .frame(width: resetSide, height: resetSide)
                            .background(Color.black.opacity(0.78), in: Circle())
                            .overlay(Circle().stroke(theme.accent.opacity(0.72), lineWidth: 1.2))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Batteria completamente carica")
                    .position(x: resetX + resetSide * 1.43, y: resetY - resetSide * 0.62)
                    .zIndex(38)
                }

                // Reset indipendente dalla Telemetria, visibile con mappa ON/OFF.
                GPSTripResetControl(theme: theme)
                    .frame(width: resetSide, height: resetSide)
                    .position(x: resetX, y: resetY)
                    .zIndex(38)

                GPSHeader(theme: theme, now: now,
                          positionAvailable: gps.currentCoordinate(at: now) != nil,
                          speedAvailable: gps.currentSpeed(at: now) != nil,
                          bmsAvailable: live != nil,
                          showsBMS: vehicleMode == EcoVehicleMode.bms.rawValue,
                          showsCAN: isCAN)
                    .frame(width: w, height: h * 0.125)
                    .position(x: w * 0.5, y: h * 0.0625)
                    .zIndex(40)
            }
            .frame(width: w, height: h)
            .clipped()
        }
        // GPS e itinerario continuano a progredire anche mentre MapKit
        // non è renderizzato sotto la copertina musicale.
        .confirmationDialog(isCAN ? "Batteria completamente carica?" : "Hai effettuato un pieno?",
                            isPresented: $confirmFull, titleVisibility: .visible) {
            Button("Conferma pieno") {
                if isCAN { sevcon.synchronizeBattery(percent: 100) }
                else { gps.recordUniversalFull() }
            }
            Button("Annulla", role: .cancel) {}
        } message: {
            Text(isCAN ? "Imposta il SOC stimato al 100%, senza modificare la centralina." : "L’autonomia stimata tornerà al valore configurato. L’app non può leggere il livello reale del serbatoio.")
        }
        .onReceive(gps.$lastGPSCoordinate) { coordinate in
            if musicEnabled, let coordinate {
                navigation.updateProgress(at: coordinate)
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(musicEnabled
            ? "Cruscotto Ecojumbo con lettore musicale"
            : (mapEnabled ? "Cruscotto Ecojumbo con mappa e percorso GPS"
                          : "Cruscotto Ecojumbo con letture della batteria"))
    }
}

// Pulsante dedicato per azzerare trip e profilo/dislivello del viaggio.
// Il contachilometri totale non viene mai azzerato.
@MainActor
private struct GPSTripResetControl: View {
    @EnvironmentObject private var sevcon: EMTSevconReader
    @AppStorage("ecojumbo.vehicle.mode") private var vehicleMode = EcoVehicleMode.bms.rawValue
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var gps: GPSRideManager
    let theme: CockpitTheme

    var body: some View {
        GeometryReader { geo in
            let side = min(geo.size.width, geo.size.height)
            Image(systemName: "arrow.uturn.backward.circle.fill")
                .font(.system(size: side * 0.48, weight: .medium))
                .symbolRenderingMode(.monochrome)
            .foregroundStyle(colorScheme == .light
                             ? Color(white: 0.20) : .white.opacity(0.93))
            .frame(width: side, height: side)
            .background {
                Circle().fill(colorScheme == .light
                              ? Color.white.opacity(0.88)
                              : Color.black.opacity(0.78))
            }
            .overlay {
                Circle().stroke(theme.accent.opacity(0.72), lineWidth: 1.2)
            }
            .contentShape(Circle())
            .onLongPressGesture(minimumDuration: 0.5) {
                gps.resetTrip()
                if vehicleMode == EcoVehicleMode.sevcon.rawValue { sevcon.resetTrip() }
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Azzera trip e dislivello")
        .accessibilityHint("Tieni premuto per mezzo secondo")
        .accessibilityAddTraits(.isButton)
    }
}

// Build 66: i due ginocchi sono speculari rispetto al centro GPS effettivo.
private enum GPSHorizonSymmetry {
    static func corners(width w: CGFloat, height h: CGFloat)
        -> (leftKnee: CGPoint, leftContact: CGPoint,
            rightContact: CGPoint, rightKnee: CGPoint) {
        let axis = GPSDialLayout.centerX(width: w, height: h)
        let rightKnee = CGPoint(x: w * 0.54, y: h * 0.099)
        let rightContact = CGPoint(x: w * 0.45, y: h * 0.244)
        let leftKnee = CGPoint(x: 2 * axis - rightKnee.x, y: rightKnee.y)
        let leftContact = CGPoint(x: 2 * axis - rightContact.x, y: rightContact.y)
        return (leftKnee, leftContact, rightContact, rightKnee)
    }

    static func temperatureFrame(width w: CGFloat, height h: CGFloat)
        -> (centerX: CGFloat, width: CGFloat) {
        let points = corners(width: w, height: h)
        let fraction: CGFloat = (0.158 - 0.099) / (0.244 - 0.099)
        let lineX = points.leftKnee.x
            + (points.leftContact.x - points.leftKnee.x) * fraction
        let leftInset = max(4, w * 0.007)
        let rightLimit = lineX - max(8, w * 0.012)
        let availableWidth = max(52, rightLimit - leftInset)
        let temperatureWidth = min(136, w * 0.108, availableWidth)
        return (leftInset + temperatureWidth / 2, temperatureWidth)
    }
}

// Build 71: eliminato il profilo arancione esterno, duplicato sotto la top bar.
// Resta soltanto GPSHorizonLine con raccordi simmetrici e maschera del quadrante.
// La top bar illumina soltanto lo spazio interno al cockpit (sotto il bordo).
// Disegnata con gli stessi raccordi e asse della linea GPS originale.
private struct GPSTopInteriorMask: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        let radius = CockpitContourGeometry.cornerRadius(in: rect.size)
        let corners = GPSHorizonSymmetry.corners(width: w, height: h)
        var left = CockpitContourGeometry.roundedPath(points: [
            CGPoint(x: 0, y: h * 0.099),
            corners.leftKnee,
            corners.leftContact
        ], corners: [1], radius: radius)
        left.addLine(to: CGPoint(x: corners.leftContact.x, y: h))
        left.addLine(to: CGPoint(x: 0, y: h))
        left.closeSubpath()
        var right = CockpitContourGeometry.roundedPath(points: [
            corners.rightContact,
            corners.rightKnee,
            CGPoint(x: w, y: h * 0.099)
        ], corners: [1], radius: radius)
        right.addLine(to: CGPoint(x: w, y: h))
        right.addLine(to: CGPoint(x: corners.rightContact.x, y: h))
        right.closeSubpath()
        left.addPath(right)
        return left
    }
}

// Build 87: la top bar GPS conserva solo la linea metallica grigia destra.
// Build 89 — due sole superfici contigue: fascia SOPRA la top bar destra
// e area a SINISTRA del tachimetro. Niente settore colorato a destra
// del quadrante: la fascia superiore si chiude sul cerchio metallico.
private struct GPSUpperLayerFootprint: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        let d = GPSDialLayout.size(width: w, height: h)
        let centerX = GPSDialLayout.centerX(width: w, height: h)
        let centerY = h * 0.494
        let center = CGPoint(x: centerX, y: centerY)
        let circleRadius = d * GPSDialLayout.outerProfileDiameterFactor / 2
            + GPSMetalContourStyle.strokeWidth(for: d) / 2 + 3

        let bridge = GPSLowerLineGeometry.points(in: rect)
        guard bridge.count == 4 else { return Path() }
        let leftFoot = bridge[0]
        let leftShoulder = bridge[1]

        // Incrocio reale tra il lato sinistro del ponte e il cerchio.
        // Segui la circonferenza, poi il ponte, fino al bordo BASSO.
        func bridgePoint(_ fraction: CGFloat) -> CGPoint {
            CGPoint(x: leftShoulder.x + (leftFoot.x - leftShoulder.x) * fraction,
                    y: leftShoulder.y + (leftFoot.y - leftShoulder.y) * fraction)
        }
        var low: CGFloat = 0
        var high: CGFloat = 1
        for _ in 0..<40 {
            let mid = (low + high) / 2
            let sample = bridgePoint(mid)
            let dx = sample.x - center.x
            let dy = sample.y - center.y
            if dx * dx + dy * dy < circleRadius * circleRadius {
                low = mid
            } else {
                high = mid
            }
        }
        let intersection = bridgePoint((low + high) / 2)
        let terminalAngle = Darwin.atan2(Double(intersection.y - centerY),
                                         Double(intersection.x - centerX)) - 2 * Double.pi

        var left = Path()
        left.move(to: .zero)
        left.addLine(to: CGPoint(x: centerX, y: 0))
        left.addLine(to: CGPoint(x: centerX, y: centerY - circleRadius))
        // Arco esterno del lato sinistro, non una retta verticale sul disco.
        for step in 1...96 {
            let fraction = Double(step) / 96
            let angle = -Double.pi / 2
                + (terminalAngle + Double.pi / 2) * fraction
            left.addLine(to: CGPoint(
                x: centerX + circleRadius * CGFloat(Darwin.cos(angle)),
                y: centerY + circleRadius * CGFloat(Darwin.sin(angle))))
        }
        left.addLine(to: CGPoint(x: leftFoot.x - 3, y: leftFoot.y))
        // Build 93: la diagonale gialla continua il fianco sinistro
        // del ponte fino al bordo inferiore, senza tratto verticale.
        let bridgeRise = max(1, leftFoot.y - leftShoulder.y)
        let continuation = (h - leftFoot.y) / bridgeRise
        let leftBottomX = leftFoot.x + (leftFoot.x - leftShoulder.x) * continuation - 3
        left.addLine(to: CGPoint(x: leftBottomX, y: h))
        left.addLine(to: CGPoint(x: 0, y: h))
        left.closeSubpath()

        // Build 96: il layer si appoggia direttamente al bordo inferiore
        // della linea metallica, senza il vecchio distacco di 3 pt.
        // La linea rimane sopra il riempimento nello ZStack del cockpit.
        // Chiudere sul cerchio, mai scendere da rightContact fino al dock.
        let corners = GPSHorizonSymmetry.corners(width: w, height: h)
        let topBarFillEdge = GPSMetalContourStyle.inset(for: d)
            + GPSMetalContourStyle.strokeWidth(for: d) / 2
        var upper = CockpitContourGeometry.roundedPath(points: [
            CGPoint(x: corners.rightContact.x, y: corners.rightContact.y + topBarFillEdge),
            CGPoint(x: corners.rightKnee.x, y: corners.rightKnee.y + topBarFillEdge),
            CGPoint(x: w, y: h * 0.099 + topBarFillEdge)
        ], corners: [1],
           radius: CockpitContourGeometry.cornerRadius(in: rect.size))
        upper.addLine(to: CGPoint(x: w, y: 0))
        upper.addLine(to: CGPoint(x: centerX, y: 0))
        upper.addLine(to: CGPoint(x: centerX, y: centerY - circleRadius))
        upper.closeSubpath()
        left.addPath(upper)

        // Build 90: NON aggiungere il foro al tracciato composito.
        // L'esclusione del quadrante avviene con una maschera separata,
        // evitando l'inversione della regola pari/dispari fra sottopercorsi.
        return left
    }
}

// Build 90: due esclusioni indipendenti, applicate in serie.
// Usare due maschere, NON sommare i fori a GPSUpperLayerFootprint:
// l'even-odd di un tracciato composto può riempire il disco per parità.
private struct GPSDialExteriorMask: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        let d = GPSDialLayout.size(width: w, height: h)
        let centerX = GPSDialLayout.centerX(width: w, height: h)
        // Build 94: il foro del layer segue il nuovo bordo NERO ridotto,
        // senza lasciare una fascia inutilizzata intorno al tachimetro.
        // La traccia metallica e la scala restano entrambe all'interno.
        let radius = d * GPSDialLayout.outerProfileDiameterFactor / 2 + 3
        var exterior = Path(rect)
        exterior.addEllipse(in: CGRect(x: centerX - radius,
                                       y: h * 0.494 - radius,
                                       width: 2 * radius,
                                       height: 2 * radius))
        return exterior
    }
}

// L'interno del ponte e la parte centrale sotto di esso restano
// sempre liberi dal colore, anche dove si sovrappongono al quadrante.
private struct GPSBridgeExteriorMask: Shape {
    func path(in rect: CGRect) -> Path {
        var exterior = Path(rect)
        exterior.addPath(GPSLowerShade().path(in: rect))
        return exterior
    }
}

private struct GPSUpperGradientLayer: View {
    @Environment(\.colorScheme) private var colorScheme
    let theme: CockpitTheme
    var body: some View {
        GeometryReader { geo in
            let d = GPSDialLayout.size(width: geo.size.width, height: geo.size.height)
            let daylight = colorScheme == .light
            let day = theme.dayTopBar
            let from = daylight ? Color(themeHex: day.left) : theme.topBarGradientStart
            let to = daylight ? Color(themeHex: day.right) : theme.topBarGradientEnd
            let lightOpacity = daylight ? theme.dayGradientLightOpacity : theme.gradientLightOpacity
            let shadowOpacity = daylight ? theme.dayGradientShadowOpacity : theme.gradientShadowOpacity
            let highOpacity = daylight ? theme.dayGradientHighOpacity : theme.gradientHighOpacity
            let lowOpacity = daylight ? theme.dayGradientLowOpacity : theme.gradientLowOpacity
            let high = daylight ? Color(themeHex: day.high) : theme.topBarHighFade
            let low = daylight ? Color(themeHex: day.low) : theme.topBarLowFade
            let underGlow = daylight ? Color(themeHex: day.underGlow) : theme.topBarUnderGlow
            ZStack {
                GPSUpperLayerFootprint()
                    .fill(underGlow.opacity(theme.glow(for: 2) * (daylight ? 0.22 : 0.40) * lightOpacity),
                          style: FillStyle(eoFill: true))
                    .blur(radius: max(10, d * 0.036))
                    // Nessuna luce può invadere tachimetro, telemetria o dock.
                    .mask(GPSUpperLayerFootprint()
                        .fill(style: FillStyle(eoFill: true)))
                // Quattro direzioni indipendenti: dal bordo al centro.
                GPSUpperLayerFootprint()
                    .fill(LinearGradient(stops: [
                        .init(color: from.opacity(lightOpacity), location: 0),
                        .init(color: .clear, location: 0.60)
                    ], startPoint: .leading, endPoint: .trailing),
                    style: FillStyle(eoFill: true))
                    .opacity(daylight ? 0.72 : 0.84)
                GPSUpperLayerFootprint()
                    .fill(LinearGradient(stops: [
                        .init(color: .clear, location: 0.40),
                        .init(color: to.opacity(shadowOpacity), location: 1)
                    ], startPoint: .leading, endPoint: .trailing),
                    style: FillStyle(eoFill: true))
                    .opacity(daylight ? 0.72 : 0.84)

                // Build 91: due velature verticali indipendenti.
                // La prima si dissolve dal bordo alto verso il centro;
                // la seconda dal bordo basso verso il centro.
                // Le maschere esterne applicate alla ZStack escludono
                // ENTRAMBE, insieme al glow, da tachimetro e ponte.
                GPSUpperLayerFootprint()
                    .fill(LinearGradient(stops: [
                        .init(color: high.opacity(highOpacity), location: 0),
                        .init(color: high.opacity(0.28 * highOpacity), location: 0.20),
                        .init(color: .clear, location: 0.45)
                    ], startPoint: .top, endPoint: .bottom),
                    style: FillStyle(eoFill: true))
                GPSUpperLayerFootprint()
                    .fill(LinearGradient(stops: [
                        .init(color: .clear, location: 0.55),
                        .init(color: low.opacity(0.28 * lowOpacity), location: 0.80),
                        .init(color: low.opacity(lowOpacity), location: 1)
                    ], startPoint: .top, endPoint: .bottom),
                    style: FillStyle(eoFill: true))

                // Build 93: luce interna spostata verso il centro
                // dell'app. Resta confinata al layer esterno: non può
                // invadere tachimetro o ponte grazie alle due maschere.
                GPSUpperLayerFootprint()
                    .stroke(underGlow.opacity(
                        theme.glow(for: 2) * (daylight ? 0.36 : 0.72) * lightOpacity),
                        lineWidth: max(2, d * 0.015))
                    .blur(radius: max(5, d * 0.028))
                    .offset(x: d * 0.023, y: d * 0.012)
                    .mask(GPSUpperLayerFootprint()
                        .fill(style: FillStyle(eoFill: true)))
            }
            // Entrambe le maschere si applicano DOPO blur e riempimento.
            // Il quadrante e tutto il ponte sono esclusi in modo indipendente.
            .mask(GPSDialExteriorMask().fill(style: FillStyle(eoFill: true)))
            .mask(GPSBridgeExteriorMask().fill(style: FillStyle(eoFill: true)))
            // GPSBridgeUpperMask NON va applicata: troncherebbe il lato
            // sinistro prima del bordo basso, come nella build 88.
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

// Build 93 — anteprima dell'INTERO cockpit, non una griglia di campioni.
// Riutilizza i tracciati reali GPS (quadrante, scala, top bar e ponte),
// con i colori del draft ancora non salvato. I valori senza dati sono
// trattini, mai una telemetria dimostrativa presentata come reale.
struct EcoCockpitThemeMiniature: View {
    let palette: EcoThemePalette
    @Environment(\.colorScheme) private var colorScheme

    private func tone(_ index: Int) -> Color {
        Color(themeHex: palette.colors[index])
    }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let d = GPSDialLayout.size(width: w, height: h)
            let cx = GPSDialLayout.centerX(width: w, height: h)
            let panelLeft = EcoCockpitDockGeometry.standardLeft(width: w, height: h)
            let panelWidth = max(1, w - EcoCockpitDockGeometry.rightInset(width: w) - panelLeft)

            ZStack {
                // Stesso fondale chiaro del cockpit reale quando è selezionato Day Mode.
                (colorScheme == .light
                    ? Color(red: 0.94, green: 0.96, blue: 0.985) : tone(0))

                miniatureLayer(d: d)
                    .frame(width: w, height: h)

                Circle()
                    .fill(colorScheme == .light
                          ? Color(red: 0.94, green: 0.96, blue: 0.985) : tone(0))
                    .frame(width: d * GPSDialLayout.outerProfileDiameterFactor,
                           height: d * GPSDialLayout.outerProfileDiameterFactor)
                    .position(x: cx, y: h * 0.494)

                SpeedScaleTicks(d: d)
                    .scaleEffect(GPSDialLayout.speedScaleMagnification)
                    .frame(width: d, height: d)
                    .position(x: cx, y: h * 0.494)
                GPSMetalInnerRing()
                    .frame(width: d, height: d)
                    .position(x: cx, y: h * 0.494)
                GPSLuminousCircleStroke(color: tone(22),
                    diameter: GPSDialLayout.innerRingDiameter(for: d),
                    stroke: GPSDialLayout.innerRingStroke(for: d),
                    glowIntensity: palette.glow(for: 22))
                    .position(x: cx, y: h * 0.494)
                // Anche l'anteprima usa il cerchio e il colore del draft.
                GPSConcentricAccentRing(color: tone(21),
                                        glowIntensity: palette.glow(for: 21))
                    .frame(width: w, height: h)

                // Solo il valore non disponibile: l'anteprima non inventa velocità.
                Text("—")
                    .font(.custom("Arial-BoldMT", size: d * 0.25))
                    .foregroundStyle(tone(11))
                    .position(x: cx, y: h * 0.49)
                Text("ODO — km")
                    .font(.system(size: d * 0.028, weight: .bold))
                    .foregroundStyle(.white.opacity(0.8))
                    .position(x: cx, y: h * 0.69)
                Text("km/h")
                    .font(.system(size: d * 0.065, weight: .bold))
                    .foregroundStyle(.white)
                    .position(x: cx, y: h * 0.755)

                GPSLowerGlow(theme: .copper)
                    .frame(width: w, height: h)
                Text("— kW")
                    .font(.system(size: d * 0.066, weight: .bold))
                    .foregroundStyle(tone(9))
                    .position(x: cx, y: h * 0.875)

                miniatureTelemetry(width: panelWidth, height: h * 0.60)
                    .frame(width: panelWidth, height: h * 0.60)
                    .position(x: panelLeft + panelWidth / 2, y: h * 0.44)

                // Ogni icona deve misurarsi sull'ALTEZZA DELLA BARRA,
                // non su tutta l'altezza del cockpit come nella 93.
                miniatureHeader(width: w, height: h * 0.10)
                    .frame(width: w, height: h * 0.10)
                    .position(x: w / 2, y: h * 0.05)
                // Le cinque icone del dock usano la loro vera altezza;
                // mai scalate sull'altezza totale dell'anteprima.
                miniatureDock(height: h * 0.082)
                    .frame(width: panelWidth, height: h * 0.082)
                    .position(x: panelLeft + panelWidth / 2, y: h * 0.925)
            }
            .frame(width: w, height: h)
            .clipped()
        }
        .aspectRatio(2.16, contentMode: .fit)
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Anteprima completa del cockpit: tachimetro, top bar, ponte kilowatt senza barra, telemetria e comandi")
    }

    private func miniatureLayer(d: CGFloat) -> some View {
        let daylight = colorScheme == .light
        let day = palette.dayTopBar
        let from = daylight ? Color(themeHex: day.left) : tone(15)
        let to = daylight ? Color(themeHex: day.right) : tone(16)
        let lightOpacity = daylight ? palette.dayLightOpacity : palette.lightOpacity
        let shadowOpacity = daylight ? palette.dayShadowOpacity : palette.shadowOpacity
        let highOpacity = daylight ? palette.dayHighOpacity : palette.highOpacity
        let lowOpacity = daylight ? palette.dayLowOpacity : palette.lowOpacity
        let high = daylight ? Color(themeHex: day.high) : tone(19)
        let low = daylight ? Color(themeHex: day.low) : tone(20)
        let underGlow = daylight ? Color(themeHex: day.underGlow) : tone(2)
        return ZStack {
            GPSUpperLayerFootprint()
                .fill(LinearGradient(stops: [
                    .init(color: from.opacity(lightOpacity), location: 0),
                    .init(color: .clear, location: 0.60)
                ], startPoint: .leading, endPoint: .trailing),
                style: FillStyle(eoFill: true))
                .opacity(daylight ? 0.72 : 0.84)
            GPSUpperLayerFootprint()
                .fill(LinearGradient(stops: [
                    .init(color: .clear, location: 0.40),
                    .init(color: to.opacity(shadowOpacity), location: 1)
                ], startPoint: .leading, endPoint: .trailing),
                style: FillStyle(eoFill: true))
                .opacity(daylight ? 0.72 : 0.84)
            GPSUpperLayerFootprint()
                .fill(LinearGradient(stops: [
                    .init(color: high.opacity(highOpacity), location: 0),
                    .init(color: .clear, location: 0.45)
                ], startPoint: .top, endPoint: .bottom),
                style: FillStyle(eoFill: true))
            GPSUpperLayerFootprint()
                .fill(LinearGradient(stops: [
                    .init(color: .clear, location: 0.55),
                    .init(color: low.opacity(lowOpacity), location: 1)
                ], startPoint: .top, endPoint: .bottom),
                style: FillStyle(eoFill: true))
            GPSUpperLayerFootprint()
                .stroke(underGlow.opacity(palette.glow(for: 2) * (daylight ? 0.36 : 0.72) * lightOpacity),
                        lineWidth: max(2, d * 0.015))
                .blur(radius: max(5, d * 0.028))
                .offset(x: d * 0.023, y: d * 0.012)
                .mask(GPSUpperLayerFootprint().fill(style: FillStyle(eoFill: true)))
        }
        .mask(GPSDialExteriorMask().fill(style: FillStyle(eoFill: true)))
        .mask(GPSBridgeExteriorMask().fill(style: FillStyle(eoFill: true)))
    }

    private func miniatureTelemetry(width: CGFloat, height: CGFloat) -> some View {
        let gap = max(3, height * 0.025)
        return VStack(spacing: gap) {
            Text("T E L E M E T R I A")
                .font(.system(size: height * 0.05, weight: .bold))
                .foregroundStyle(colorScheme == .light ? Color.black.opacity(0.75) : .white.opacity(0.75))
                .frame(maxWidth: .infinity)
            HStack(spacing: gap) {
                miniatureTile("SOC", "—%", height: height * 0.22)
                miniatureTile("V BAT", "— V", height: height * 0.22)
            }
            HStack(spacing: gap) {
                miniatureTile("AUT", "— km", height: height * 0.22)
                miniatureTile("TRIP", "— km", height: height * 0.22)
            }
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("DISL")
                    Spacer()
                    Text("— m")
                }
                .font(.system(size: height * 0.065, weight: .semibold))
                .foregroundStyle(colorScheme == .light ? Color.black.opacity(0.83) : .white.opacity(0.83))
                Spacer(minLength: 0)
                Path { p in
                    p.move(to: CGPoint(x: width * 0.03, y: 8))
                    p.addLine(to: CGPoint(x: width * 0.22, y: 14))
                    p.addLine(to: CGPoint(x: width * 0.40, y: 9))
                    p.addLine(to: CGPoint(x: width * 0.64, y: 17))
                    p.addLine(to: CGPoint(x: width * 0.96, y: 11))
                }
                .stroke(tone(1).opacity(0.38), lineWidth: 1.3)
                .frame(height: 22)
            }
            .padding(gap)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 5))
        }
        .frame(width: width, height: height)
    }

    private func miniatureTile(_ title: String, _ value: String, height: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: height * 0.17, weight: .semibold))
                .foregroundStyle(.white.opacity(0.70))
            Text(value)
                .font(.system(size: height * 0.26, weight: .bold))
                .foregroundStyle(.white)
            Spacer(minLength: 0)
            Capsule().fill(tone(4).opacity(0.24)).frame(height: max(1, height * 0.035))
        }
        .padding(5)
        .frame(maxWidth: .infinity, minHeight: height, maxHeight: height)
        .background {
            let daytime = colorScheme == .light
            let lightOpacity = daytime ? palette.dayLightOpacity : palette.lightOpacity
            let shadowOpacity = daytime ? palette.dayShadowOpacity : palette.shadowOpacity
            let from = daytime ? Color(themeHex: palette.dayTopBar.left) : tone(15)
            let to = daytime ? Color(themeHex: palette.dayTopBar.right) : tone(16)
            RoundedRectangle(cornerRadius: 5)
                .fill(.white.opacity(0.055))
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(LinearGradient(
                            colors: [from.opacity((daytime ? 0.38 : 0.32) * lightOpacity),
                                     .clear,
                                     to.opacity((daytime ? 0.38 : 0.32) * shadowOpacity)],
                            startPoint: .leading, endPoint: .trailing))
                }
        }
    }

    private func miniatureHeader(width: CGFloat, height: CGFloat) -> some View {
        HStack(spacing: 5) {
            Image("EcojumboMark")
                .resizable()
                .scaledToFit()
                .frame(width: height * 1.10, height: height * 0.66)
            Text("—:—")
                .font(.system(size: height * 0.50, weight: .bold))
                .foregroundStyle(.white)
            Spacer(minLength: 0)
            Image(systemName: "location.north.fill")
            Image(systemName: "bluetooth")
            Image(systemName: "battery.100")
        }
        .font(.system(size: height * 0.47))
        .foregroundStyle(.white)
        .padding(.horizontal, 8)
    }

    private func miniatureDock(height: CGFloat) -> some View {
        HStack(spacing: 0) {
            miniatureButton("map.fill", "Mappa", height: height)
            miniatureButton("chart.bar.fill", "Viaggi", height: height)
            miniatureButton("gearshape.fill", "Setup", height: height)
            miniatureButton("paintpalette.fill", "Temi", height: height)
            miniatureButton("sun.max.fill", "Tema", height: height)
        }
    }

    private func miniatureButton(_ symbol: String, _ label: String, height: CGFloat) -> some View {
        VStack(spacing: 1) {
            Image(systemName: symbol).font(.system(size: height * 0.41))
            Text(label).font(.system(size: height * 0.17, weight: .medium))
        }
        .foregroundStyle(.white.opacity(0.68))
        .frame(maxWidth: .infinity)
    }
}

private struct GPSHorizonLine: View {
    @Environment(\.colorScheme) private var colorScheme
    let theme: CockpitTheme
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let radius = CockpitContourGeometry.cornerRadius(in: geo.size)
            let corners = GPSHorizonSymmetry.corners(width: w, height: h)
            let right = CockpitContourGeometry.roundedPath(points: [
                corners.rightContact, corners.rightKnee,
                CGPoint(x: w, y: h * 0.099)
            ], corners: [1], radius: radius)
            let line = right
            let dialSize = GPSDialLayout.size(width: w, height: h)
            let dialCenterX = GPSDialLayout.centerX(width: w, height: h)
            let metalLine = line.applying(CGAffineTransform(
                translationX: 0, y: GPSMetalContourStyle.inset(for: dialSize)))
            let metalRadius = dialSize * GPSDialLayout.metalRingDiameterFactor / 2
                + GPSMetalContourStyle.strokeWidth(for: dialSize) / 2
            let visibleOutsideMetalRing = Path { path in
                path.addRect(CGRect(x: 0, y: 0, width: w, height: h))
                path.addEllipse(in: CGRect(x: dialCenterX - metalRadius,
                                           y: h * 0.494 - metalRadius,
                                           width: metalRadius * 2, height: metalRadius * 2))
            }
            metalLine.stroke(GPSMetalContourStyle.gradient(for: colorScheme),
                             style: StrokeStyle(lineWidth: GPSMetalContourStyle.strokeWidth(for: dialSize)))
                .mask(visibleOutsideMetalRing.fill(style: FillStyle(eoFill: true)))
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

@MainActor
private struct GPSHeader: View {
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var sevcon: EMTSevconReader
    @State private var showGPSDiagnostics = false
    let theme: CockpitTheme
    let now: Date
    let positionAvailable: Bool
    let speedAvailable: Bool
    let bmsAvailable: Bool
    var showsBMS: Bool = true
    var showsCAN: Bool = false

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            HStack(spacing: max(7, h * 0.20)) {
                // Nella top bar resta solo il logo; il termometro è
                // indipendente e più in basso nel cruscotto.
                Image("EcojumboMark")
                    .resizable().scaledToFit()
                    .frame(width: h * 0.75, height: h * 0.65)
                    .frame(width: h * 1.08, height: h * 0.94)
                Rectangle().fill(colorScheme == .light
                                 ? Color.black.opacity(0.33) : .white.opacity(0.55))
                    .frame(width: 1, height: h * 0.40)
                SystemClockText()
                    .font(.system(size: h * 0.44, weight: .bold))
                    .monospacedDigit()
                Spacer(minLength: 0)
                Button { showGPSDiagnostics = true } label: {
                    HStack(spacing: max(5, h * 0.09)) {
                        Image(systemName: "location.north.fill")
                        Circle().fill(speedAvailable ? theme.accent
                                      : (positionAvailable ? Color.yellow : Color.gray))
                            .frame(width: max(5, h * 0.14), height: max(5, h * 0.14))
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Apri diagnostica GPS e velocità")
                .accessibilityHint(speedAvailable ? "Velocità GPS disponibile"
                    : (positionAvailable ? "Posizione attiva, velocità non misurata" : "Posizione assente"))
                Rectangle().fill(colorScheme == .light
                                 ? Color.black.opacity(0.33) : .white.opacity(0.55))
                    .frame(width: 1, height: h * 0.43)
                if showsBMS {
                    BluetoothGlyph()
                        .frame(width: h * 0.27, height: h * 0.43)
                    Circle().fill(bmsAvailable ? theme.accent : .gray)
                        .frame(width: max(5, h * 0.14), height: max(5, h * 0.14))
                    Rectangle().fill(colorScheme == .light
                                     ? Color.black.opacity(0.33) : .white.opacity(0.55))
                        .frame(width: 1, height: h * 0.43)

                }
                if showsCAN {
                    Menu {
                        Button(sevcon.sessionButtonTitle) { sevcon.toggleSession() }
                        Button { sevcon.connectUsing152(true) } label: {
                            Label("Wi-Fi", systemImage: sevcon.canWiFi152 ? "checkmark" : "wifi")
                        }
                        Button { sevcon.connectUsing152(false) } label: {
                            Label("Bluetooth", systemImage: sevcon.canWiFi152 ? "antenna.radiowaves.left.and.right" : "checkmark")
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: sevcon.canWiFi152 ? "wifi" : "antenna.radiowaves.left.and.right")
                                .symbolRenderingMode(.monochrome).foregroundStyle(Color.white)
                            Circle().fill(sevcon.telemetryActive ? Color.green : (sevcon.active && !sevcon.terminal ? Color.orange : Color.gray))
                                .frame(width: max(5, h * 0.14), height: max(5, h * 0.14))
                        }
                        .frame(minWidth: 44, minHeight: 44)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(sevcon.sessionButtonTitle)
                    Rectangle().fill(Color.white.opacity(0.55)).frame(width: 1, height: h * 0.43)
                }
                PhoneChargeMeter()
            }
            .font(.system(size: max(13, h * 0.34), weight: .medium))
            .foregroundStyle(colorScheme == .light ? Color(white: 0.15) : .white)
            .padding(.horizontal, max(14, w * 0.031))
            .padding(.bottom, h * 0.08)
            .frame(width: w, height: h)
        }
        .sheet(isPresented: $showGPSDiagnostics) {
            GPSDiagnosticsView()
        }
    }
}

// Diagnostica non invasiva, accessibile toccando l'icona GPS nell'header.
// Nessun dato simulato, né coordinate registrate o inviate all'esterno.
@MainActor
private struct GPSDiagnosticsView: View {
    @EnvironmentObject private var gps: GPSRideManager

    var body: some View {
        NavigationStack {
            Form {
                Section("Stato GPS") {
                    Text(gps.speedStatus())
                    LabeledContent("Autorizzazione", value: gps.authorizationDescription)
                    LabeledContent("Posizione precisa", value: gps.hasPreciseLocation ? "Attiva" : "Disattiva")
                    LabeledContent("Velocità sul tachimetro",
                                   value: gps.currentSpeed().map {
                                       String(format: "%.1f km/h", $0)
                                   } ?? "Non disponibile")
                }
                Section("Ultimo aggiornamento Core Location") {
                    LabeledContent("Età ultimo fix",
                                   value: gps.lastGPSFixTime.map {
                                       String(format: "%.0f s", max(0, Date().timeIntervalSince($0)))
                                   } ?? "Nessun fix")
                    LabeledContent("Precisione orizzontale",
                                   value: gps.lastHorizontalAccuracy.map {
                                       String(format: "±%.0f m", $0)
                                   } ?? "Non disponibile")
                    LabeledContent("Velocità nativa",
                                   value: gps.lastNativeSpeed.map {
                                       $0 >= 0 ? String(format: "%.1f km/h", $0 * 3.6) : "Non misurata (−1)"
                                   } ?? "Nessun dato")
                    LabeledContent("Incertezza velocità",
                                   value: gps.lastNativeSpeedAccuracy.map {
                                       $0 >= 0 ? String(format: "%.1f m/s", $0) : "Non comunicata"
                                   } ?? "Nessun dato")
                    LabeledContent("Diagnostica", value: gps.speedDiagnostic)
                }
                Section {
                    Button("Riprova acquisizione GPS") { gps.retryLocation() }
                    Button("Apri Impostazioni posizione") {
                        if let settings = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(settings)
                        }
                    }
                } footer: {
                    Text("Per misurare la velocità in modo affidabile, consenti l'accesso alla posizione precisa. Il trattino resta visibile quando iOS non restituisce una misura attendibile.")
                }
            }
            .navigationTitle("Diagnostica GPS")
        }
    }
}

// Il dock GPS inferiore controlla la mappa senza duplicare i tasti sopra
// la cartografia; Home rimane gestita dalla RootView.
enum GPSMapCommand {
    case toggleNavigation, toggleProjection, noseView, focusRoute
    case recenter, zoomIn, zoomOut
}

@MainActor
final class GPSMapControlStore: ObservableObject {
    static let shared = GPSMapControlStore()
    @Published var is3D = true
    @Published var headingUp = false
    let commands = PassthroughSubject<GPSMapCommand, Never>()
    private init() {}
    func send(_ command: GPSMapCommand) { commands.send(command) }
}

// Clip esatto dei due raccordi arancioni. Le coordinate sono quelle del
// cockpit, convertite nello spazio locale di MapKit (64% × 95,5%).
// A differenza del solo fade radiale, questi due tagli eliminano i cunei
// che sbordavano sopra la linea alta e sotto il ponte dei kW.
private enum GPSMapContourSpace {
    static func cockpitSize(for rect: CGRect) -> CGSize {
        CGSize(width: rect.width / 0.64, height: rect.height / 0.955)
    }

    static func local(_ point: CGPoint, cockpit: CGSize) -> CGPoint {
        CGPoint(x: point.x - cockpit.width * 0.36,
                y: point.y - cockpit.height * 0.045)
    }
}

// Build 95: MapKit passa fino al bordo concentrico del tachimetro,
// con esattamente 2pt di luce tra bordo esterno dell'anello e mappa.
// Ritaglio geometrico netto: elimina il vecchio fade radiale di 12–28pt,
// che creava una larga fascia scura non richiesta.
private struct GPSMapDialClearanceClip: Shape {
    func path(in rect: CGRect) -> Path {
        let cockpit = GPSMapContourSpace.cockpitSize(for: rect)
        let d = GPSDialLayout.size(width: cockpit.width, height: cockpit.height)
        let center = GPSMapContourSpace.local(
            CGPoint(x: GPSDialLayout.centerX(width: cockpit.width, height: cockpit.height),
                    y: cockpit.height * 0.494), cockpit: cockpit)
        let radius = GPSDialLayout.mapExclusionRadius(for: d)
        var visible = Path(rect)
        visible.addEllipse(in: CGRect(x: center.x - radius, y: center.y - radius,
                                      width: radius * 2, height: radius * 2))
        return visible
    }
}

private struct GPSMapTopContourClip: Shape {
    func path(in rect: CGRect) -> Path {
        let cockpit = GPSMapContourSpace.cockpitSize(for: rect)
        let w = cockpit.width
        let h = cockpit.height
        // Build 99: il riferimento non è il neon originale ma il bordo
        // INFERIORE dello stroke metallico, spostato verso il basso.
        // Mappa e cover condividono questa forma: nessun pixel oltrepassa
        // il profilo grigio visibile (anche con altri diametri iPhone).
        let d = GPSDialLayout.size(width: w, height: h)
        let metalBottom = GPSMetalContourStyle.inset(for: d)
            + GPSMetalContourStyle.strokeWidth(for: d) / 2
        let clearance = max(1.5, h * 0.002)
        let lowerEdge = metalBottom + clearance
        let corners = GPSHorizonSymmetry.corners(width: w, height: h)
        let corner = CockpitContourGeometry.cornerRadius(in: cockpit)
        let start = GPSMapContourSpace.local(
            CGPoint(x: corners.rightContact.x, y: corners.rightContact.y + lowerEdge),
            cockpit: cockpit)
        let elbow = GPSMapContourSpace.local(
            CGPoint(x: corners.rightKnee.x, y: corners.rightKnee.y + lowerEdge),
            cockpit: cockpit)
        let rightEnd = GPSMapContourSpace.local(
            CGPoint(x: w, y: h * 0.099 + lowerEdge), cockpit: cockpit)

        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.height))
        path.addLine(to: CGPoint(x: rect.width, y: rect.height))
        path.addLine(to: rightEnd)
        // La stessa curva tangente dello stroke di GPSHorizonLine.
        path.addArc(tangent1End: elbow, tangent2End: start, radius: corner)
        path.addLine(to: start)
        path.addLine(to: CGPoint(x: 0, y: start.y))
        path.closeSubpath()
        return path
    }
}

private struct GPSMapLowerContourClip: Shape {
    func path(in rect: CGRect) -> Path {
        let cockpit = GPSMapContourSpace.cockpitSize(for: rect)
        let h = cockpit.height
        let points = GPSLowerLineGeometry.points(
            in: CGRect(origin: .zero, size: cockpit))
        let corner = CockpitContourGeometry.cornerRadius(in: cockpit)
        let clearance = max(2, h * 0.003)
        // Teniamo la cartografia a DESTRA del fianco discendente dei kW.
        // Sotto il piede destro, niente triangolo con testo "Maps/Legal".
        let topLeft = GPSMapContourSpace.local(points[1], cockpit: cockpit)
        let topRight = GPSMapContourSpace.local(points[2], cockpit: cockpit)
        let foot = GPSMapContourSpace.local(points[3], cockpit: cockpit)
        let safeTopLeft = CGPoint(x: topLeft.x, y: topLeft.y - clearance)
        let safeTopRight = CGPoint(x: topRight.x + clearance,
                                   y: topRight.y - clearance)
        let safeFoot = CGPoint(x: foot.x + clearance, y: foot.y - clearance)

        var path = Path()
        path.move(to: .zero)
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: rect.height))
        path.addLine(to: CGPoint(x: safeFoot.x, y: rect.height))
        path.addLine(to: safeFoot)
        // Raggio del raccordo identico a GPSLowerContour.
        path.addArc(tangent1End: safeTopRight, tangent2End: safeTopLeft,
                    radius: corner)
        path.addLine(to: safeTopLeft)
        path.addLine(to: CGPoint(x: 0, y: safeTopLeft.y))
        path.closeSubpath()
        return path
    }
}

// Riga indirizzo su mappa trasparente, senza sfondi o sfumature dedicate.
// Ricerca e anteprima della navigazione NON presentano NavigationStack né
// aprono un'altra pagina: la mappa è figlia del cockpit GPS.
@MainActor
private struct GPSCockpitMap: View {
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var gps: GPSRideManager
    @StateObject private var navigation = EcoNavigationStore.shared
    @AppStorage("ecojumbo.mapsDestination") private var destination = ""
    @State private var camera: MapCameraPosition = .userLocation(followsHeading: false, fallback: .automatic)
    @State private var visibleCamera: MapCamera?
    @State private var hasCenteredOnGPS = false
    @State private var followsUser = true
    @State private var followDistance: CLLocationDistance = 2600
    @State private var mapViewportSize: CGSize = .zero
    @StateObject private var mapControls = GPSMapControlStore.shared
    @State private var lastKnownHeading: CLLocationDirection?
    let theme: CockpitTheme

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            // Il ritaglio concentrico segue le coordinate reali del
            // cockpit; il margine mappa/anello è di soli 2 punti.
            ZStack(alignment: .top) {
                Map(position: $camera) {
                    // Freccia veicolo: niente indicatore blu rotondo di default.
                    // Rotazione in base alla rotta/compass reali; senza heading
                    // valido rimane una semplice freccia rivolta verso nord.
                    if let coordinate = gps.currentCoordinate() {
                        Annotation("", coordinate: coordinate, anchor: .center) {
                            Image(systemName: "location.north.fill")
                                .font(.system(size: 29, weight: .black))
                                // Il puntatore GPS dello scooter è sempre azzurro neon,
                                // indipendentemente dal tema scelto per il cockpit.
                                .foregroundStyle(Color(red: 0.0, green: 0.82, blue: 1.0))
                                .shadow(color: colorScheme == .light
                                        ? .white.opacity(0.96) : .black.opacity(0.92),
                                        radius: 3)
                                .shadow(color: Color(red: 0.0, green: 0.82, blue: 1.0).opacity(0.75),
                                        radius: 5)
                                .rotationEffect(.degrees(
                                    (gps.currentHeading() ?? 0) - (visibleCamera?.heading ?? 0)
                                ))
                                .frame(width: 48, height: 48)
                                .accessibilityLabel("Posizione dello scooter")
                        }
                        .annotationTitles(.hidden)
                    }
                    if let roadRoute = navigation.route {
                        MapPolyline(roadRoute.polyline)
                            .stroke(theme.accent, lineWidth: 5)
                    }
                    if let coordinate = navigation.destinationCoordinate {
                        Marker(navigation.destinationName, coordinate: coordinate)
                    }
                }
                // Terreno ed edifici 3D dove Apple Maps li rende disponibili.
                .mapStyle(.standard(elevation: mapControls.is3D ? .realistic : .flat))
                // La mappa standard eredita il tema diurno/notturno dalla WindowGroup.
                .environment(\.colorScheme, colorScheme)
                .mapControls { MapCompass() }
                .onMapCameraChange(frequency: .onEnd) { context in
                    visibleCamera = context.camera
                    // Se l'utente trascina la mappa, non riportarla subito
                    // sulla posizione dello scooter.
                    if camera.positionedByUser { followsUser = false }
                }
                // La mappa è piena fino a 2pt fuori dall'anello,
                // senza banda sfumata e senza coprire il tachimetro.
                .mask(GPSMapDialClearanceClip()
                    .fill(style: FillStyle(eoFill: true)))
                // I segmenti arancioni sono veri bordi di clipping, anche
                // nei raccordi obliqui e nei due triangoli di confine.
                .mask(GPSMapTopContourClip())
                .mask(GPSMapLowerContourClip())
                // Full bleed fino al bordo inferiore del display; il margine
                // basso si fonde nel cockpit senza banda rettangolare.
                .mask(LinearGradient(stops: [
                    .init(color: .white, location: 0),
                    .init(color: .white, location: 0.82),
                    .init(color: .white.opacity(0.70), location: 0.91),
                    .init(color: .clear, location: 1)
                ], startPoint: .top, endPoint: .bottom))
                // Nessuna fascia o ombra tra testo GPS/indirizzo e cartografia.

                VStack(alignment: .leading, spacing: 7) {
                    // GPS e ricerca indirizzo nella STESSA barra, non su due fasce.
                    HStack(spacing: max(6, w * 0.008)) {
                        Label("GPS", systemImage: "location.north.fill")
                            .font(.system(size: min(19, max(12, h * 0.028)), weight: .bold))
                            .fixedSize()
                        Rectangle()
                            .fill(colorScheme == .light ? Color.black.opacity(0.36) : .white.opacity(0.40))
                            .frame(width: 1, height: min(25, h * 0.038))
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(colorScheme == .light ? Color(white: 0.30) : .white.opacity(0.70))
                        TextField("Indirizzo di destinazione", text: $destination)
                            .font(.system(size: min(19, max(12, h * 0.030))))
                            .foregroundStyle(colorScheme == .light ? Color(white: 0.15) : .white)
                            .tint(theme.accent)
                            .textInputAutocapitalization(.words)
                            .autocorrectionDisabled()
                            .submitLabel(.search)
                            .onSubmit(calculateRoute)
                            .accessibilityLabel("Cerca destinazione GPS")
                        if navigation.route != nil && w > 780 {
                            Text(navigation.distanceLabel)
                                .font(.caption)
                                .lineLimit(1)
                                .foregroundStyle(colorScheme == .light ? Color(white: 0.25) : .white.opacity(0.77))
                        }
                        Button(action: calculateRoute) {
                            Image(systemName: "arrow.triangle.turn.up.right.diamond.fill")
                                .foregroundStyle(theme.accent)
                        }
                        .disabled(navigation.isLoading ||
                                  destination.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        .accessibilityLabel("Calcola itinerario stradale")
                        if navigation.route != nil {
                            Button {
                                navigation.clear()
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundStyle(colorScheme == .light ? Color(white: 0.15) : .white)
                            }
                            .accessibilityLabel("Cancella itinerario")
                        }
                    }
                    .font(.system(size: min(22, max(14, h * 0.034)), weight: .semibold))
                    .buttonStyle(.plain)
                    .padding(.horizontal, max(10, w * 0.017))
                    .frame(height: max(43, min(60, h * 0.089)))
                    // La fascia sagomata sottostante fornisce il fondo:
                    // nessun riquadro nero arrotondato che stacchi il ginocchio.
                    .background(Color.clear)
                    // La mappa parte dietro al quadrante; la ricerca rimane
                    // a destra del bordo del tachimetro, sempre cliccabile.
                    .padding(.leading, w * 0.285)
                    .padding(.trailing, max(10, w * 0.022))

                    // Nessun pannello manovra sopra la mappa:
                    // solo il simbolo dentro il tachimetro.
                    if navigation.isLoading {
                        ProgressView("Calcolo il percorso…")
                            .font(.caption)
                            .padding(8)
                            .background(colorScheme == .light ? Color.white.opacity(0.88) : .black.opacity(0.78),
                                        in: RoundedRectangle(cornerRadius: 8))
                            .padding(.leading, w * 0.255)
                    } else if let errorMessage = navigation.errorMessage {
                        Text(errorMessage)
                            .font(.footnote)
                            .foregroundStyle(.orange)
                            .lineLimit(2)
                            .padding(8)
                            .background(colorScheme == .light ? Color.white.opacity(0.88) : .black.opacity(0.78),
                                        in: RoundedRectangle(cornerRadius: 8))
                            .padding(.leading, w * 0.255)
                    }
                    Spacer(minLength: 0)
                }
                // Il bordo superiore si allinea alla top bar della Home GPS.
                .padding(.top, h * 0.0565 + max(8, h * 0.014))
                .frame(width: w, height: h, alignment: .topLeading)

                // Build 43: nessuna card BMS sopra la cartografia.

            }
            .frame(width: w, height: h)
            // Ritaglio sul composito MapKit + barra ricerca + messaggi:
            // la maschera interna MapKit da sola non ritagliava i controlli.
            .mask(GPSMapTopContourClip())
            // Nessuna clip arrotondata e nessun bordo rettangolare sulla mappa.
            .onAppear {
                mapViewportSize = geo.size
                gps.start()
                hasCenteredOnGPS = gps.currentCoordinate() != nil
                if navigation.isNavigating {
                    mapControls.headingUp = true
                    activateNoseView()
                } else {
                    focusOnRoute()
                }
                if navigation.isWaitingForGPS {
                    Task {
                        await navigation.resumePendingRoute(origin: gps.currentCoordinate())
                    }
                }
            }
            .onChange(of: geo.size) { _, newSize in
                mapViewportSize = newSize
                if followsUser, let point = gps.currentCoordinate() {
                    followCamera(at: point)
                }
            }
            .onReceive(gps.$lastGPSCoordinate) { coordinate in
                guard let coordinate, gps.currentCoordinate() != nil else { return }
                if navigation.isWaitingForGPS {
                    Task {
                        await navigation.resumePendingRoute(origin: gps.currentCoordinate())
                    }
                }
                navigation.updateProgress(at: coordinate)
                if let course = gps.currentCourse() { lastKnownHeading = course }
                if !hasCenteredOnGPS {
                    hasCenteredOnGPS = true
                    if navigation.route == nil { recenterOnUser() }
                } else if followsUser {
                    followCamera(at: coordinate)
                }
            }
            .onChange(of: navigation.routeRevision) { _, _ in focusOnRoute() }
            .onReceive(mapControls.commands) { command in
                switch command {
                case .toggleNavigation:
                    if navigation.isNavigating { navigation.stopNavigation() }
                    else { startNavigation() }
                case .toggleProjection: toggleProjection()
                case .noseView: activateNoseView()
                case .focusRoute: focusOnRoute()
                case .recenter: recenterOnUser()
                case .zoomIn: zoom(inward: true)
                case .zoomOut: zoom(inward: false)
                }
            }
        }
    }

    private func startNavigation() {
        guard navigation.startNavigation(at: gps.currentCoordinate()) else { return }
        activateNoseView()
    }

    private func activateNoseView() {
        guard let point = gps.currentCoordinate() else { return }
        mapControls.headingUp = true
        followsUser = true
        followDistance = min(followDistance, 950)
        if let course = gps.currentCourse() { lastKnownHeading = course }
        followCamera(at: point)
    }

    // La mappa 3D usa inclinazione 55°, la 2D è realmente vista dall'alto.
    private func toggleProjection() {
        mapControls.is3D.toggle()
        if followsUser, let point = gps.currentCoordinate() {
            followCamera(at: point)
        } else if let current = visibleCamera {
            camera = .camera(MapCamera(centerCoordinate: current.centerCoordinate,
                                       distance: current.distance,
                                       heading: current.heading, pitch: mapControls.is3D ? 55 : 0))
        }
    }

    private func followCamera(at coordinate: CLLocationCoordinate2D) {
        guard CLLocationCoordinate2DIsValid(coordinate) else { return }
        let course = gps.currentCourse()
        if let course { lastKnownHeading = course }
        let heading = mapControls.headingUp ? (course ?? lastKnownHeading ?? 0) : 0
        // Visuale dal muso: sposta lievemente il centro della telecamera
        // in avanti nella direzione di marcia, mantenendo il veicolo più in basso.
        let lookAhead = mapControls.headingUp && (course != nil || lastKnownHeading != nil)
            ? min(230, max(45, followDistance * 0.14)) : 0
        let bearing = heading * .pi / 180
        let longitudeScale = max(0.2, abs(cos(coordinate.latitude * .pi / 180)))
        // Il veicolo si colloca a metà dello spazio EFFETTIVAMENTE visibile
        // fra il bordo destro del quadrante e il bordo sinistro della barra SOC.
        // Spostiamo il centro della telecamera: le coordinate reali e il
        // tracciato MKPolyline non vengono mai alterati.
        let mapWidth = mapViewportSize.width
        let mapHeight = mapViewportSize.height
        let fullWidth = mapWidth / 0.64
        let fullHeight = mapHeight / 0.955
        let dialSize = GPSDialLayout.size(width: fullWidth, height: fullHeight)
        let dialRightX = GPSDialLayout.centerX(width: fullWidth, height: fullHeight)
            + dialSize * 0.508
        let batteryWidth = max(36, min(52, fullWidth * 0.037))
        let batteryInset = max(9, fullWidth * 0.010)
        let batteryLeftX = fullWidth - batteryInset - batteryWidth
        let targetX = (dialRightX + batteryLeftX) / 2 - fullWidth * 0.36
        let horizontalPixels = max(-mapWidth * 0.25,
                                   min(mapWidth * 0.25, targetX - mapWidth / 2))
        // Distanza metrica proporzionale all'altezza della viewport, con
        // orientamento coerente a heading-up e zoom. Non tocca il GPS.
        let cameraLateralMeters = mapHeight > 1
            ? Double(horizontalPixels / mapHeight) * followDistance
                * (mapControls.is3D ? 0.82 : 0.95) : 0
        let northMeters = lookAhead * cos(bearing) + cameraLateralMeters * sin(bearing)
        let eastMeters = lookAhead * sin(bearing) - cameraLateralMeters * cos(bearing)
        let center = CLLocationCoordinate2D(
            latitude: coordinate.latitude + northMeters / 111_320,
            longitude: coordinate.longitude + eastMeters / (111_320 * longitudeScale))
        camera = .camera(MapCamera(centerCoordinate: center,
                                   distance: followDistance,
                                   heading: heading, pitch: mapControls.is3D ? 55 : 0))
    }

    private func recenterOnUser() {
        guard let point = gps.currentCoordinate() else {
            focusOnRoute()
            return
        }
        followsUser = true
        mapControls.headingUp = false
        followDistance = 1100
        followCamera(at: point)
    }

    private func zoom(inward: Bool) {
        let factor: CLLocationDistance = inward ? 0.64 : 1.56
        if let current = visibleCamera {
            let distance = min(90_000, max(150, current.distance * factor))
            if followsUser, let point = gps.currentCoordinate() {
                followDistance = distance
                followCamera(at: point)
            } else {
                camera = .camera(MapCamera(centerCoordinate: current.centerCoordinate,
                                           distance: distance,
                                           heading: current.heading, pitch: mapControls.is3D ? 55 : 0))
            }
        } else if let point = gps.currentCoordinate() {
            let distance: CLLocationDistance = inward ? 650 : 2400
            followDistance = distance
            followCamera(at: point)
        } else {
            focusOnRoute()
        }
    }

    private func calculateRoute() {
        Task {
            await navigation.plan(destination: destination, origin: gps.currentCoordinate())
        }
    }

    private func focusOnRoute() {
        if let route = navigation.route {
            followsUser = false
            let region = MKCoordinateRegion(route.polyline.boundingMapRect)
            let sw = CLLocation(latitude: region.center.latitude - region.span.latitudeDelta / 2,
                                longitude: region.center.longitude - region.span.longitudeDelta / 2)
            let ne = CLLocation(latitude: region.center.latitude + region.span.latitudeDelta / 2,
                                longitude: region.center.longitude + region.span.longitudeDelta / 2)
            let diagonal = sw.distance(from: ne)
            camera = .camera(MapCamera(centerCoordinate: region.center,
                                       distance: min(90_000, max(1600, diagonal * 1.8)),
                                       heading: 0, pitch: mapControls.is3D ? 55 : 0))
        } else if let point = gps.currentCoordinate() {
            followsUser = true
            followDistance = 2600
            followCamera(at: point)
        } else if let destinationPoint = navigation.destinationCoordinate {
            // Se manca il GPS, mostra la destinazione realmente trovata:
            // non una vista continentale indistinta né una partenza inventata.
            followsUser = false
            camera = .camera(MapCamera(centerCoordinate: destinationPoint,
                                       distance: 4500, heading: 0,
                                       pitch: mapControls.is3D ? 55 : 0))
        } else {
            followsUser = true
            // Non inventare coordinate in assenza di un fix GPS reale.
            camera = .userLocation(followsHeading: false, fallback: .automatic)
        }
    }
}

// Indicatore verticale SOC esclusivo della modalità mappa.
// I valori arrivano unicamente da un frame JK BMS recente e validato.
@MainActor
private struct GPSMapBatteryRail: View {
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var bluetooth: JKBluetoothManager
    let theme: CockpitTheme
    let now: Date

    private var live: JKSnapshot? {
        guard bluetooth.isConnected, let snap = bluetooth.snapshot,
              abs(now.timeIntervalSince(snap.date)) < 10 else { return nil }
        return snap
    }

    var body: some View {
        GeometryReader { geo in
            let height = geo.size.height
            let snapshot = live
            let charge = snapshot.map { CGFloat(min(1, max(0, Double($0.soc) / 100.0))) }
            VStack(spacing: max(5, height * 0.025)) {
                Image(systemName: "bolt.fill")
                    .font(.system(size: max(13, geo.size.width * 0.40), weight: .bold))
                    .foregroundStyle(theme.accent)
                Text(snapshot.map { "\($0.soc)%" } ?? "—%")
                    .font(.system(size: max(10, geo.size.width * 0.285),
                                  weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                    .foregroundStyle(colorScheme == .light ? Color(white: 0.13) : .white)
                GeometryReader { bar in
                    ZStack(alignment: .bottom) {
                        Capsule()
                            .fill(colorScheme == .light
                                  ? Color(white: 0.82) : Color(white: 0.04))
                        if let charge {
                            Capsule()
                                .fill(LinearGradient(colors: [
                                    theme.secondary, theme.accent
                                ], startPoint: .bottom, endPoint: .top))
                                .frame(height: max(0, (bar.size.height - 5) * charge))
                                .padding(.horizontal, 3)
                                .padding(.bottom, 3)
                        }
                    }
                    .overlay {
                        Capsule().stroke(theme.accent.opacity(0.52), lineWidth: 0.9)
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, max(5, geo.size.width * 0.13))
            .padding(.vertical, max(8, height * 0.025))
            .frame(width: geo.size.width, height: height)
            .background(colorScheme == .light
                        ? Color.white.opacity(0.86) : Color.black.opacity(0.66),
                        in: RoundedRectangle(cornerRadius: geo.size.width * 0.33))
            .overlay {
                RoundedRectangle(cornerRadius: geo.size.width * 0.33)
                    .stroke(theme.accent.opacity(0.62), lineWidth: 1.1)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(live.map {
            "Carica residua batteria \($0.soc) percento"
        } ?? "Carica residua non disponibile: BMS non collegato")
    }
}

// Autonomia basata su percorrenza GPS ed energia effettivamente erogata
// durante la sessione BMS. Senza almeno 5 km e 0,1 kWh, nessuna previsione.
private struct EcoRangeEstimate {
    let kilometers: Double
    // Frazione della percorrenza a piena carica stimata dallo stesso consumo.
    let fractionOfFull: Double

    init?(snapshot: JKSnapshot?, session: RideSession) {
        guard let snapshot, let km = session.observedTripKm,
              km >= 5, session.dischargedKWh > 0.1,
              snapshot.remainingAh.isFinite, snapshot.ratedAh.isFinite,
              snapshot.voltage.isFinite, snapshot.ratedAh > 0,
              snapshot.remainingAh >= 0, snapshot.voltage > 0 else { return nil }
        let consumptionKWhPerKm = session.dischargedKWh / km
        guard consumptionKWhPerKm.isFinite, consumptionKWhPerKm > 0.001 else {
            return nil
        }
        let remainingEnergyKWh = snapshot.remainingAh * snapshot.voltage / 1000
        let remainingRange = remainingEnergyKWh / consumptionKWhPerKm
        guard remainingRange.isFinite, remainingRange >= 0 else { return nil }
        kilometers = min(999, remainingRange)
        fractionOfFull = min(1, max(0, snapshot.remainingAh / snapshot.ratedAh))
    }
}

// Pannello standard senza mappa: letture Telemetria senza card.
// Telemetria SENZA pannello: righe, barre e testi direttamente sullo
// sfondo originale del cockpit, senza cornice, card o ombre dedicate.
// Tutte le misure restano LIVE:
// Nessun valore fittizio viene usato quando BMS o GPS non sono disponibili.
@MainActor
private struct GPSExpandedReadings: View {
    @EnvironmentObject private var sevcon: EMTSevconReader
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var gps: GPSRideManager
    @EnvironmentObject private var bluetooth: JKBluetoothManager
    @AppStorage("ecojumbo.vehicle.mode") private var vehicleMode = EcoVehicleMode.bms.rawValue
    @AppStorage("ecojumbo.vehicle.fullRangeKm") private var fullRangeKm = 0.0
    @AppStorage("ecojumbo.vehicle.averageSpeedScaleKmh") private var averageSpeedScaleKmh = 130.0
    let theme: CockpitTheme
    let now: Date

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let height = geo.size.height
            let insetX = max(8, min(18, width * 0.024))
            let insetY = max(6, min(13, height * 0.019))
            let innerHeight = max(1, height - 2 * insetY)
            let headerHeight = max(24, min(40, innerHeight * 0.105))
            let tileGap = max(5, min(10, height * 0.022))
            // Due righe di card quadranti + DISL alta quanto due card.
            // Il totale occupa esattamente lo spazio tra top bar e dock.
            let cardHeight = max(1, (innerHeight - headerHeight - 3 * tileGap) / 4)
            let dislHeight = 2 * cardHeight
            let snapshot = bluetooth.snapshot
            let live = vehicleMode == EcoVehicleMode.bms.rawValue &&
                bluetooth.isConnected && snapshot.map({
                    abs(now.timeIntervalSince($0.date)) < 10
                }) == true ? snapshot : nil
            let autonomy = EcoRangeEstimate(snapshot: live, session: bluetooth.session)
            let tripAverage = gps.averageRecentTripKm(at: now)
            let fuelFraction = gps.universalEstimatedFuelFraction(fullRange: fullRangeKm)
            let remainingFuelRange = gps.universalEstimatedRemainingKm(fullRange: fullRangeKm)
            let averageSpeed = gps.averageMovingSpeedKmh

            VStack(spacing: tileGap) {
                HStack(spacing: max(7, width * 0.015)) {
                    Rectangle().fill(theme.accent.opacity(0.75))
                        .frame(width: max(15, width * 0.052), height: 1)
                    Text("TELEMETRIA")
                        .font(.system(size: max(11, min(17, headerHeight * 0.40)),
                                      weight: .semibold, design: .rounded))
                        .tracking(2.0)
                        .foregroundStyle(colorScheme == .light
                                         ? Color(white: 0.33) : Color(white: 0.65))
                    Rectangle().fill(theme.accent.opacity(0.75))
                        .frame(width: max(15, width * 0.052), height: 1)
                }
                .frame(maxWidth: .infinity)
                .frame(height: headerHeight)

                // SOC | V BAT
                // AUT | TRIP
                LazyVGrid(columns: [GridItem(.flexible(), spacing: tileGap),
                                    GridItem(.flexible(), spacing: tileGap)],
                          spacing: tileGap) {
                    if vehicleMode == EcoVehicleMode.universal.rawValue {
                        telemetryTile("CARB",
                                      value: fuelFraction.map {
                                          String(format: "%.0f%%", $0 * 100)
                                      } ?? "—%",
                                      fraction: fuelFraction,
                                      showsBar: true, scaleLabel: "Stima GPS",
                                      height: cardHeight)
                        telemetryTile("V MED",
                                      value: averageSpeed.map {
                                          String(format: "%.1f km/h", $0)
                                      } ?? "— km/h",
                                      fraction: averageSpeed.flatMap {
                                          CockpitBarMath.unit($0, maximum: averageSpeedScaleKmh)
                                      },
                                      showsBar: true,
                                      scaleLabel: String(format: "Scala %.0f", averageSpeedScaleKmh),
                                      height: cardHeight)
                        telemetryTile("AUT",
                                      value: remainingFuelRange.map {
                                          String(format: "%.0f km", $0)
                                      } ?? "— km",
                                      fraction: fuelFraction,
                                      showsBar: true, scaleLabel: "Stima GPS",
                                      height: cardHeight)
                    } else {
                        telemetryTile("SOC",
                                      value: vehicleMode == EcoVehicleMode.sevcon.rawValue
                                        ? (sevcon.batteryEstimate.soc.map { String(format: "~%.0f%%", $0 * 100) } ?? "—%")
                                        : (live.map { "\($0.soc)%" } ?? "—%"),
                                      fraction: vehicleMode == EcoVehicleMode.sevcon.rawValue
                                        ? sevcon.batteryEstimate.soc : live.map { Double($0.soc) / 100.0 },
                                      showsBar: true,
                                      scaleLabel: vehicleMode == EcoVehicleMode.sevcon.rawValue
                                        ? (sevcon.batteryEstimate.provisionalSOC == true ? "Stima indicativa" : (sevcon.batteryEstimate.uncertainCoverage || sevcon.batteryEstimate.possibleCharge ? "Stima da verificare" : "Stima CAN")) : nil,
                                      height: cardHeight)

                        telemetryTile("V BAT",
                                      value: vehicleMode == EcoVehicleMode.sevcon.rawValue
                                        ? (sevcon.voltage.map { String(format: "~%.1f V", $0) } ?? "— V")
                                        : (live.map { String(format: "%.1f V", $0.voltage) } ?? "— V"),
                                      fraction: vehicleMode == EcoVehicleMode.sevcon.rawValue
                                        ? sevcon.voltage.map { min(1, max(0, ($0 - 50) / 23)) }
                                        : live.map { min(1, max(0, ($0.voltage - 50) / 23)) },
                                      showsBar: true, height: cardHeight)

                        telemetryTile("AUT",
                                      value: vehicleMode == EcoVehicleMode.sevcon.rawValue
                                        ? (sevcon.batteryEstimate.remainingKm.map { String(format: "~%.0f km", $0) } ?? "— km")
                                        : (autonomy.map { String(format: "%.0f km", $0.kilometers) } ?? "— km"),
                                      fraction: vehicleMode == EcoVehicleMode.sevcon.rawValue
                                        ? sevcon.batteryEstimate.soc : autonomy?.fractionOfFull,
                                      showsBar: true,
                                      scaleLabel: vehicleMode == EcoVehicleMode.sevcon.rawValue ? "Stima con riserva" : nil,
                                      height: cardHeight)
                    }

                    telemetryTile("TRIP",
                                  value: String(format: "%.1f km", gps.tripKm),
                                  fraction: tripAverage.flatMap {
                                      CockpitBarMath.unit(gps.tripKm, maximum: $0)
                                  },
                                  showsBar: true,
                                  scaleLabel: tripAverage.map {
                                      String(format: "Media 7 gg: %.1f km", $0)
                                  } ?? "Media 7 gg: —",
                                  height: cardHeight)
                }
                .frame(maxWidth: .infinity)

                // Grafico dislivello a tutta larghezza e doppia altezza.
                dislevelCard(height: dislHeight)
            }
            .frame(width: max(1, width - 2 * insetX), height: innerHeight)
            .padding(.horizontal, insetX)
            .padding(.vertical, insetY)
            .frame(width: width, height: height)
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Telemetria")
    }

    private var tileBackground: Color {
        colorScheme == .light ? Color.white.opacity(0.36) : Color.white.opacity(0.038)
    }

    // Esattamente gli stessi DUE colori configurabili della top bar.
    // Anche le card reagiscono subito a Day/Night e ai temi personali;
    // l'opacità lascia leggibili testo, grafico e dati BMS reali.
    private var telemetryCardGradient: LinearGradient {
        let day = colorScheme == .light
        let from = day ? Color(themeHex: theme.dayTopBar.left) : theme.topBarGradientStart
        let to = day ? Color(themeHex: theme.dayTopBar.right) : theme.topBarGradientEnd
        let lightOpacity = day ? theme.dayGradientLightOpacity : theme.gradientLightOpacity
        let shadowOpacity = day ? theme.dayGradientShadowOpacity : theme.gradientShadowOpacity
        return LinearGradient(stops: [
            .init(color: from.opacity((day ? 0.38 : 0.32) * lightOpacity), location: 0),
            .init(color: .clear, location: 0.50),
            .init(color: to.opacity((day ? 0.38 : 0.32) * shadowOpacity), location: 1)
        ], startPoint: .leading, endPoint: .trailing)
    }

    private var telemetryCardBackground: some View {
        let day = colorScheme == .light
        let high = day ? Color(themeHex: theme.dayTopBar.high) : theme.topBarHighFade
        let low = day ? Color(themeHex: theme.dayTopBar.low) : theme.topBarLowFade
        let highOpacity = day ? theme.dayGradientHighOpacity : theme.gradientHighOpacity
        let lowOpacity = day ? theme.dayGradientLowOpacity : theme.gradientLowOpacity
        return RoundedRectangle(cornerRadius: 10)
            .fill(tileBackground)
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .fill(telemetryCardGradient)
            }
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .fill(LinearGradient(stops: [
                        .init(color: high.opacity(highOpacity * 0.32), location: 0),
                        .init(color: .clear, location: 0.48)
                    ], startPoint: .top, endPoint: .bottom))
            }
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .fill(LinearGradient(stops: [
                        .init(color: .clear, location: 0.52),
                        .init(color: low.opacity(lowOpacity * 0.32), location: 1)
                    ], startPoint: .top, endPoint: .bottom))
            }
    }

    private func telemetryTile(_ label: String, value: String,
                               fraction: Double?, showsBar: Bool = false,
                               scaleLabel: String? = nil,
                               height: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 5) {
                Text(label)
                    .font(.system(size: max(10, min(13, height * 0.205)),
                                  weight: .medium, design: .rounded))
                    .tracking(0.6)
                    .foregroundStyle(colorScheme == .light
                                     ? Color(white: 0.32) : Color(white: 0.68))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                Spacer(minLength: 0)
                if let scaleLabel {
                    Text(scaleLabel)
                        .font(.system(size: max(8, min(10, height * 0.15)),
                                      weight: .medium, design: .rounded))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                }
            }
            Spacer(minLength: 0)
            Text(value)
                .font(.system(size: max(13, min(23, height * 0.30)),
                              weight: .bold, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(colorScheme == .light ? Color(white: 0.10) : .white)
                .lineLimit(1)
                .minimumScaleFactor(0.58)
            if showsBar {
                // A dato BMS mancante la barra resta vuota, senza valori simulati.
                TelemetrySlimBar(fraction: fraction, theme: theme)
                    .frame(height: max(3, min(6, height * 0.075)))
                    .padding(.top, 2)
            }
        }
        .padding(.horizontal, max(7, height * 0.14))
        .padding(.vertical, max(5, height * 0.10))
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: height)
        .background(telemetryCardBackground)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(scaleLabel.map { "\(label): \(value). \($0)" }
            ?? "\(label): \(value)")
    }

    private func dislevelCard(height: CGFloat) -> some View {
        VStack(spacing: 2) {
            HStack(spacing: 6) {
                Text("DISL")
                    .font(.system(size: max(11, min(15, height * 0.12)),
                                  weight: .semibold, design: .rounded))
                    .tracking(0.6)
                    .foregroundStyle(colorScheme == .light
                                     ? Color(white: 0.32) : Color(white: 0.68))
                Spacer(minLength: 0)
                Text(gps.tripElevationMeters.map {
                    String(format: "%+.0f m", $0)
                } ?? "— m")
                    .font(.system(size: max(15, min(27, height * 0.22)),
                                  weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(colorScheme == .light ? Color(white: 0.10) : .white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
            .frame(height: height * 0.29)

            GPSTripAltitudeSparkline(points: gps.altitudeProfile,
                color: theme.altitudeGraphColor, glowIntensity: theme.altitudeGraphGlow)
                .frame(maxWidth: .infinity)
                .frame(height: max(12, height * 0.62))
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 4)
        .frame(maxWidth: .infinity)
        .frame(height: height)
        .background(telemetryCardBackground)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("DISL: " + (gps.tripElevationMeters.map {
            String(format: "%+.0f m", $0)
        } ?? "— m"))
    }
}

// Progressi sottili e luminosi, soltanto per SOC, tensione e autonomia.
private struct TelemetrySlimBar: View {
    let fraction: Double?
    let theme: CockpitTheme

    var body: some View {
        GeometryReader { geo in
            let progress = fraction.map { min(1, max(0, $0)) }
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color(white: 0.15).opacity(0.88))
                    .overlay {
                        Capsule().stroke(Color.white.opacity(0.18), lineWidth: 0.7)
                    }

                if let progress, progress > 0 {
                    Capsule()
                        .fill(LinearGradient(colors: [theme.secondary, theme.accent],
                                             startPoint: .leading, endPoint: .trailing))
                        .frame(width: max(1, geo.size.width * CGFloat(progress)))
                        .shadow(color: theme.accent.opacity(0.34),
                                radius: max(1, geo.size.height * 0.52))
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .animation(.easeInOut(duration: 0.3), value: fraction)
        .accessibilityValue(fraction.map {
            "\(Int(($0 * 100).rounded())) percento della scala grafica"
        } ?? "Dati non disponibili")
    }
}


// Altitudine GPS sul percorso effettivamente registrato dal trip.
// In assenza di misure reali non viene disegnato un profilo fittizio.
private struct GPSTripAltitudeSparkline: View {
    let points: [TripAltitudePoint]
    let color: Color
    let glowIntensity: Double

    var body: some View {
        GeometryReader { geo in
            if points.count >= 2, let first = points.first, let last = points.last {
                let heights = points.map(\.altitudeMeters)
                let lowest = heights.min() ?? first.altitudeMeters
                let highest = heights.max() ?? last.altitudeMeters
                let verticalSpan = max(2.0, highest - lowest)
                let horizontalSpan = max(0.001, last.distanceKm - first.distanceKm)
                let line = altitudePath(in: geo.size, lowest: lowest,
                                        verticalSpan: verticalSpan,
                                        horizontalSpan: horizontalSpan,
                                        closeToBottom: false)
                let area = altitudePath(in: geo.size, lowest: lowest,
                                        verticalSpan: verticalSpan,
                                        horizontalSpan: horizontalSpan,
                                        closeToBottom: true)
                ZStack {
                    // La sfumatura è sotto al tracciato GPS reale, e segue
                    // sempre il colore scelto per la linea DISL.
                    area.fill(LinearGradient(
                        colors: [color.opacity(0.34), color.opacity(0.16), color.opacity(0.0)],
                        startPoint: .top, endPoint: .bottom
                    ))
                    line.stroke(color.opacity(0.72 * min(1, max(0, glowIntensity))),
                                 style: StrokeStyle(lineWidth: 6,
                                                    lineCap: .round, lineJoin: .round))
                        .blur(radius: 3.5)
                    line.stroke(color, style: StrokeStyle(lineWidth: 2,
                                                           lineCap: .round,
                                                           lineJoin: .round))
                        .shadow(color: color.opacity(0.65 * min(1, max(0, glowIntensity))),
                                radius: 3)
                }
            } else {
                // Nessun profilo o ombra inventati prima di 2 misure GPS.
                Text("Profilo GPS in attesa")
                    .font(.system(size: max(9, geo.size.height * 0.22), weight: .medium))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .accessibilityLabel("Profilo altimetrico reale del viaggio")
    }

    private func altitudePath(in size: CGSize,
                              lowest: Double,
                              verticalSpan: Double,
                              horizontalSpan: Double,
                              closeToBottom: Bool) -> Path {
        Path { path in
            for (index, point) in points.enumerated() {
                let x = CGFloat((point.distanceKm - (points.first?.distanceKm ?? 0))
                                / horizontalSpan) * size.width
                let y = size.height * CGFloat(
                    1.0 - (point.altitudeMeters - lowest) / verticalSpan
                )
                if index == 0 {
                    path.move(to: CGPoint(x: x, y: y))
                } else {
                    path.addLine(to: CGPoint(x: x, y: y))
                }
            }
            if closeToBottom {
                path.addLine(to: CGPoint(x: size.width, y: size.height))
                path.addLine(to: CGPoint(x: 0, y: size.height))
                path.closeSubpath()
            }
        }
    }
}


// Card inclinometro: il taglio superiore sinistro segue ESATTAMENTE la pendenza
// del tratto obliquo rightContact -> rightKnee della top bar GPS.
private struct GPSInclinationCardShape: Shape {
    let topLeftSlope: CGFloat

    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        let radius = min(16, min(w, h) * 0.08)
        let slope = max(0.05, topLeftSlope)
        // Smusso maggiore del 50% rispetto alla build 133;
        // la pendenza resta esattamente quella della top bar.
        let previousRun = min(min(42, max(16, w * 0.10)),
                              min(w * 0.20, h * 0.20 / slope))
        let run = previousRun * 1.50
        let rise = run * slope
        var path = Path()
        path.move(to: CGPoint(x: run, y: 0))
        path.addLine(to: CGPoint(x: w - radius, y: 0))
        path.addQuadCurve(to: CGPoint(x: w, y: radius),
                          control: CGPoint(x: w, y: 0))
        path.addLine(to: CGPoint(x: w, y: h - radius))
        path.addQuadCurve(to: CGPoint(x: w - radius, y: h),
                          control: CGPoint(x: w, y: h))
        path.addLine(to: CGPoint(x: radius, y: h))
        path.addQuadCurve(to: CGPoint(x: 0, y: h - radius),
                          control: CGPoint(x: 0, y: h))
        path.addLine(to: CGPoint(x: 0, y: rise))
        path.closeSubpath()
        return path
    }
}


@MainActor
private final class EcoCompassGForceSensor: ObservableObject {
    @Published private(set) var heading: Double?
    @Published private(set) var lateralG: Double?
    @Published private(set) var longitudinalG: Double?
    private let manager = CMMotionManager()
    private var filteredX = 0.0
    private var filteredY = 0.0
    private var lastTimestamp: TimeInterval?
    private let timeConstant = 0.25
    private let deadZone = 0.02

    func start() {
        guard manager.isDeviceMotionAvailable else { return }
        manager.deviceMotionUpdateInterval = 1.0 / 30.0
        manager.startDeviceMotionUpdates(using: .xMagneticNorthZVertical,
                                         to: .main) { [weak self] motion, _ in
            guard let self, let motion else { return }
            Task { @MainActor in
                self.heading = motion.heading >= 0 ? motion.heading : nil
                let dt = max(0.001, min(0.1, motion.timestamp - (self.lastTimestamp ?? motion.timestamp - 1.0 / 30.0)))
                self.lastTimestamp = motion.timestamp
                let alpha = 1 - exp(-dt / self.timeConstant)
                self.filteredX += alpha * (motion.userAcceleration.x - self.filteredX)
                self.filteredY += alpha * (motion.userAcceleration.y - self.filteredY)
                let magnitude = hypot(self.filteredX, self.filteredY)
                let gain = magnitude > self.deadZone ? (magnitude - self.deadZone) / magnitude : 0
                self.lateralG = self.filteredX * gain
                self.longitudinalG = self.filteredY * gain
            }
        }
    }
    func stop() {
        manager.stopDeviceMotionUpdates()
        heading = nil
        lateralG = nil
        longitudinalG = nil
        filteredX = 0
        filteredY = 0
        lastTimestamp = nil
    }
}

// Unica grande card pari all'intero blocco Telemetria, senza Liquid Glass.
@MainActor
private struct GPSInclinationPanel: View {
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var motion: EcoPowerMotionManager
    @StateObject private var extraSensors = EcoCompassGForceSensor()
    @AppStorage("ecojumbo.inclinometer.compassGForce") private var compassGForce = false
    let theme: CockpitTheme
    let topLeftSlope: CGFloat

    private var ink: Color {
        colorScheme == .light ? Color(white: 0.13) : .white
    }

    // Identico gradiente delle card Telemetria: sinistra/destra/alto/basso
    // con le rispettive opacità Day e Night e il colore del tema selezionato.
    // Lo stesso profilo sagomato è usato da tutti gli strati e dal bordo.
    private var telemetryStyleBackground: some View {
        let day = colorScheme == .light
        let from = day ? Color(themeHex: theme.dayTopBar.left) : theme.topBarGradientStart
        let to = day ? Color(themeHex: theme.dayTopBar.right) : theme.topBarGradientEnd
        let high = day ? Color(themeHex: theme.dayTopBar.high) : theme.topBarHighFade
        let low = day ? Color(themeHex: theme.dayTopBar.low) : theme.topBarLowFade
        let lightOpacity = day ? theme.dayGradientLightOpacity : theme.gradientLightOpacity
        let shadowOpacity = day ? theme.dayGradientShadowOpacity : theme.gradientShadowOpacity
        let highOpacity = day ? theme.dayGradientHighOpacity : theme.gradientHighOpacity
        let lowOpacity = day ? theme.dayGradientLowOpacity : theme.gradientLowOpacity
        let shape = Capsule()
        return shape
            .fill(day ? Color.white.opacity(0.36) : Color.white.opacity(0.038))
            .overlay {
                shape.fill(LinearGradient(stops: [
                    .init(color: from.opacity((day ? 0.38 : 0.32) * lightOpacity), location: 0),
                    .init(color: .clear, location: 0.50),
                    .init(color: to.opacity((day ? 0.38 : 0.32) * shadowOpacity), location: 1)
                ], startPoint: .leading, endPoint: .trailing))
            }
            .overlay {
                shape.fill(LinearGradient(stops: [
                    .init(color: high.opacity(highOpacity * 0.32), location: 0),
                    .init(color: .clear, location: 0.48)
                ], startPoint: .top, endPoint: .bottom))
            }
            .overlay {
                shape.fill(LinearGradient(stops: [
                    .init(color: .clear, location: 0.52),
                    .init(color: low.opacity(lowOpacity * 0.32), location: 1)
                ], startPoint: .top, endPoint: .bottom))
            }
            .overlay {
                shape.stroke(theme.inclinometerRingColor.opacity(0.35), lineWidth: 1)
            }
    }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let horizontalInset = max(4, w * 0.012)
            let verticalInset = max(4, h * 0.014)
            let dialGap = max(4, w * 0.010)
            let resetWidth = max(40, min(46, w * 0.145))
            let baseDial = max(48, min((w - 42) * 0.46, h * 0.48))
            let enlargedDial = baseDial * 1.20
            let dialWidthLimit = (w - 2 * horizontalInset - 2 * dialGap - resetWidth) / 2
            let valueHeight = max(18, min(29, h * 0.095))
            let dialHeightLimit = min(h * 0.70, h - 2 * verticalInset
                                      - valueHeight - max(3, enlargedDial * 0.020))
            let dial = max(1, min(enlargedDial, dialWidthLimit, dialHeightLimit))
            // Ripristina la distanza originale fra i centri.
            let centerDistance = dial + resetWidth + 2 * dialGap
            // Contenuto ancorato alle proporzioni landscape della 136.
            // Su iPad (e nelle finestre Stage Manager) il gruppo si riduce
            // soltanto quando lo spazio disponibile non basta.
            let requestedInset = max(10, min(18, dial * 0.10))
            let pillAvailableWidth = max(1, w - 2 * horizontalInset)
            let pillAvailableHeight = max(1, h * 0.72)
            let pillScale = min(1,
                                pillAvailableWidth / (centerDistance + dial + 2 * requestedInset),
                                pillAvailableHeight / (dial + 2 * requestedInset))
            let fittedDial = dial * pillScale
            let fittedCenterDistance = centerDistance * pillScale
            let pillInset = requestedInset * pillScale
            let pillHeight = fittedDial + 2 * pillInset
            let pillWidth = fittedCenterDistance + pillHeight
            let pillCenterY = h * 0.51
            let fittedLeftX = (w - fittedCenterDistance) / 2
            let fittedRightX = (w + fittedCenterDistance) / 2
            let valueGap = pillInset + 4
            let controlSize = max(18, min(32, fittedDial * 0.16))
            let controlOffset = fittedDial * 0.32
            let quiet = colorScheme == .light ? Color(white: 0.35) : Color(white: 0.74)

            ZStack {
                HStack(spacing: 9) {
                    Rectangle().fill(theme.inclinometerRingColor.opacity(0.8))
                        .frame(width: max(14, w * 0.06), height: 1)
                    Text("INCLINOMETRO")
                        .font(.system(size: max(11, min(17, h * 0.055)),
                                      weight: .semibold, design: .rounded))
                        .tracking(1.4)
                        .foregroundStyle(quiet)
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                    Rectangle().fill(theme.inclinometerRingColor.opacity(0.8))
                        .frame(width: max(14, w * 0.06), height: 1)
                }
                .frame(maxWidth: .infinity)
                .position(x: w / 2, y: h * 0.065)

                // Fondo unico, estremità concentriche ai due strumenti.
                // I due comandi bianchi occupano gli spazi centrali interni alla pill.
                telemetryStyleBackground
                    .frame(width: pillWidth, height: pillHeight)
                    .position(x: w / 2, y: pillCenterY)
                    .allowsHitTesting(false)

                dialView(label: compassGForce ? "BUSSOLA" : "ROLLIO",
                         value: compassGForce ? extraSensors.heading : motion.inclinationRollDegrees,
                         roll: true, side: fittedDial, valueHeight: valueHeight, valueGap: valueGap,
                         kind: compassGForce ? 1 : 0)
                    .frame(width: fittedDial)
                    .position(x: fittedLeftX,
                              y: pillCenterY + (valueGap + valueHeight) / 2)

                dialView(label: compassGForce ? "FORZA G" : "BECCHEGGIO",
                         value: compassGForce ? extraSensors.lateralG.flatMap { x in extraSensors.longitudinalG.map { hypot(x, $0) } } : motion.inclinationPitchDegrees,
                         roll: false, side: fittedDial, valueHeight: valueHeight, valueGap: valueGap,
                         kind: compassGForce ? 2 : 0)
                    .frame(width: fittedDial)
                    .position(x: fittedRightX,
                              y: pillCenterY + (valueGap + valueHeight) / 2)

                Button {
                    compassGForce.toggle()
                    if compassGForce { extraSensors.start() } else { extraSensors.stop() }
                } label: {
                    Image(systemName: "arrow.left.arrow.right")
                        .font(.system(size: controlSize * 0.66, weight: .semibold))
                        .foregroundStyle(Color.white)
                        .frame(width: controlSize, height: controlSize)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .position(x: w / 2, y: pillCenterY - controlOffset)
                .accessibilityLabel(compassGForce
                    ? "Passa a rollio e beccheggio" : "Passa a bussola e forza G")

                Button {
                    if !compassGForce { motion.zeroInclination() }
                } label: {
                    Image(systemName: "scope")
                        .font(.system(size: controlSize * 0.66, weight: .semibold))
                        .foregroundStyle(Color.white)
                        .frame(width: controlSize, height: controlSize)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .disabled(compassGForce || !motion.available)
                .position(x: w / 2, y: pillCenterY + controlOffset)
                .accessibilityLabel(compassGForce
                    ? "Azzeramento non disponibile per bussola e forza G"
                    : "Azzera inclinometro: fermarsi in piano")
            }
            .frame(width: w, height: h)
        }
        .onAppear {
            motion.setInclinationActive(true)
            if compassGForce { extraSensors.start() }
        }
        .onDisappear {
            motion.setInclinationActive(false)
            extraSensors.stop()
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Inclinometro del veicolo")
    }

    // Rollio = vista posteriore, beccheggio = vista laterale.
    // Auto e piano di appoggio ruotano insieme intorno al centro dello strumento;
    // le 72 tacche a intervalli di 5° formano una graduazione completa a 360°.
    private func dialView(label: String, value: Double?, roll: Bool,
                          side: CGFloat, valueHeight: CGFloat, valueGap: CGFloat, kind: Int = 0) -> some View {
        VStack(spacing: valueGap) {
            // Nessun titolo visibile sopra i quadranti. Il label resta
            // nell'accessibilità per distinguere rollio e beccheggio.
            ZStack {
                Circle()
                    .fill(RadialGradient(colors: [
                        theme.inclinometerRingColor.opacity(0.12),
                        colorScheme == .light ? Color.white.opacity(0.32)
                                               : Color.black.opacity(0.65)
                    ], center: .center, startRadius: 0, endRadius: side * 0.50))
                Circle()
                    .stroke(theme.inclinometerRingColor.opacity(0.14), lineWidth: side * 0.055)
                Circle()
                    .stroke(theme.inclinometerRingColor.opacity(0.85), lineWidth: 2)
                    .padding(2)
                    .shadow(color: theme.inclinometerRingColor.opacity(0.52), radius: 6)
                Circle()
                    .stroke(ink.opacity(0.17), lineWidth: 1)
                    .padding(side * 0.22)

                ForEach(0..<72, id: \.self) { tick in
                    Capsule()
                        .fill(tick.isMultiple(of: 6)
                              ? theme.inclinometerRingColor : ink.opacity(0.49))
                        .frame(width: tick.isMultiple(of: 6) ? 2.5 : 1.2,
                               height: tick.isMultiple(of: 6) ? 10
                                   : (tick.isMultiple(of: 3) ? 7 : 4))
                        .offset(y: -side * 0.43)
                        .rotationEffect(.degrees(Double(tick) * 5))
                }

                // Assi fissi di riferimento: non ruotano con il veicolo.
                Rectangle().fill(ink.opacity(0.22))
                    .frame(width: side * 0.65, height: 1)
                Rectangle().fill(ink.opacity(0.14))
                    .frame(width: 1, height: side * 0.40)

                // Veicolo e barra condividono la medesima rotazione,
                // rollio orario quando il lato destro scende; beccheggio opposto.
                // Nessuna traslazione.
                if kind == 1 {
                    Image(systemName: "location.north.fill")
                        .font(.system(size: side * 0.27))
                        .foregroundStyle(theme.compassNeedleColor)
                        .rotationEffect(.degrees(-(value ?? 0)))
                    Text("N")
                        .font(.system(size: side * 0.10, weight: .bold))
                        .foregroundStyle(theme.inclinometerHorizonColor)
                        .offset(y: -side * 0.30)
                } else if kind == 2 {
                    let x = extraSensors.lateralG ?? 0
                    let y = extraSensors.longitudinalG ?? 0
                    let scale = max(2.0, hypot(x, y))
                    ForEach(1...4, id: \.self) { ring in
                        Circle()
                            .stroke(ink.opacity(0.24), lineWidth: 1)
                            .frame(width: side * 0.78 * CGFloat(ring) / 4,
                                   height: side * 0.78 * CGFloat(ring) / 4)
                    }
                    Circle()
                        .fill(theme.gForceMarkerColor)
                        .frame(width: side * 0.10, height: side * 0.10)
                        .offset(x: side * CGFloat(x / scale) * 0.39,
                                y: -side * CGFloat(y / scale) * 0.39)
                    Text("G")
                        .font(.system(size: side * 0.10, weight: .bold))
                        .foregroundStyle(theme.inclinometerHorizonColor)
                        .offset(y: -side * 0.29)
                } else {
                ZStack {
                    Capsule()
                        .fill(theme.inclinometerHorizonColor)
                        .frame(width: side * 0.64, height: 3)
                        .shadow(color: theme.inclinometerHorizonColor.opacity(0.75),
                                radius: 5)
                    Image(systemName: roll ? "car.rear.fill" : "car.side.fill")
                        .font(.system(size: side * 0.24, weight: .medium))
                        .foregroundStyle(theme.inclinometerVehicleColor)
                        .offset(y: -side * 0.11)
                }
                .opacity(value == nil ? 0.35 : 1)
                .rotationEffect(.degrees(roll ? (value ?? 0) : -(value ?? 0)))
                .animation(.easeOut(duration: 0.16), value: value)
                }
            }
            .frame(width: side, height: side)

            Text(kind == 1 ? (value.map { String(format: "%.0f°", $0) } ?? "—°")
                 : kind == 2 ? (value.map { String(format: "%.2f G", $0) } ?? "— G")
                 : (value.map { String(format: "%+.1f°", $0) } ?? "—°"))
                .font(.system(size: max(16, side * 0.17),
                              weight: .bold, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(ink)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .frame(height: valueHeight)
                .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label + ": " + (value.map {
            String(format: "%+.1f gradi", $0)
        } ?? "misura non disponibile"))
    }
}
