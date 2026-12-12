#if EMT_CARPLAY
import CarPlay
import UIKit
import Foundation

// Shared with the phone UI. CarPlay never writes vehicle settings or
// initiates a fresh Sevcon authentication sequence on its own.
@MainActor
final class EMTCarPlayServices {
    static let shared = EMTCarPlayServices()
    let bluetooth = JKBluetoothManager()
    let gps = GPSRideManager()
    let sevcon = EMTSevconReader()
    private var sessions = Set<String>()
    var isConnected: Bool { !sessions.isEmpty }

    func connect(_ session: String) { sessions.insert(session) }
    func disconnect(_ session: String) {
        sessions.remove(session)
        let phoneVisible = UIApplication.shared.connectedScenes.contains {
            $0.session.role == .windowApplication &&
            ($0.activationState == .foregroundActive || $0.activationState == .foregroundInactive)
        }
        if !isConnected && !phoneVisible { sevcon.stop() }
    }

    enum Page: String, CaseIterable {
        case cockpit = "Cockpit", battery = "Batteria", trip = "Viaggio", connection = "Connessione"
        var icon: String {
            switch self {
            case .cockpit: return "speedometer"
            case .battery: return "battery.100percent"
            case .trip: return "road.lanes"
            case .connection: return "antenna.radiowaves.left.and.right"
            }
        }
    }

    private func recent(_ date: Date?, seconds: TimeInterval = 5) -> Bool {
        guard let date else { return false }
        let age = Date().timeIntervalSince(date)
        return age >= 0 && age <= seconds
    }
    private func row(_ title: String, _ detail: String) -> CPInformationItem {
        CPInformationItem(title: title, detail: detail)
    }
    private func number(_ value: Double?, _ unit: String, decimals: Int = 1) -> String {
        guard let value, value.isFinite else { return "—" }
        return String(format: "%.*f", decimals, value) + " " + unit
    }

    func items(for page: Page) -> [CPInformationItem] {
        let defaults = UserDefaults.standard
        let mode = defaults.string(forKey: "ecojumbo.vehicle.mode") ?? EcoVehicleMode.bms.rawValue
        let canMode = mode == EcoVehicleMode.sevcon.rawValue
        let universal = mode == EcoVehicleMode.universal.rawValue
        let canGPS = defaults.bool(forKey: "ecojumbo.can.useGPS")
        let can = sevcon.carPlayLiveValues(now: Date())
        let snapshot = bluetooth.isConnected && recent(bluetooth.snapshot?.date) ? bluetooth.snapshot : nil
        let circumference = defaults.object(forKey: "ecojumbo.can.circumference") as? Double ?? (0.4862 * Double.pi)
        let speed: Double? = canMode && !canGPS
            ? ((0.5...3.5).contains(circumference) ? can.rpm.map { abs($0) * circumference * 0.06 } : nil)
            : gps.currentSpeed()
        let estimate = sevcon.batteryEstimate
        let estimateLive = can.current != nil && recent(estimate.lastSample, seconds: 5)
        let soc: Double? = canMode ? (estimateLive ? estimate.soc.map { $0 * 100 } : nil) : snapshot.map { Double($0.soc) }
        let volts = canMode ? can.voltage : snapshot?.voltage
        let amps = canMode ? can.current : snapshot?.current
        let power = canMode ? can.watts : snapshot?.power
        var range: Double?
        if canMode {
            range = estimateLive ? estimate.remainingKm : nil
        } else if let snapshot, let km = bluetooth.session.observedTripKm,
                  km >= 5, bluetooth.session.dischargedKWh > 0.1 {
            let spent = bluetooth.session.dischargedKWh / km
            if spent > 0.001 { range = min(999, snapshot.remainingAh * snapshot.voltage / 1000 / spent) }
        }
        let fullRange = defaults.double(forKey: "ecojumbo.vehicle.fullRangeKm")
        let fuel = universal ? gps.universalEstimatedFuelFraction(fullRange: fullRange).map { $0 * 100 } : nil
        let fuelRange = universal ? gps.universalEstimatedRemainingKm(fullRange: fullRange) : nil
        let battery = universal ? fuel : soc
        let remaining = universal ? fuelRange : range
        let liveLink = universal ? gps.currentSpeed() != nil : (canMode ? can.rpm != nil && can.voltage != nil && can.current != nil : snapshot != nil)
        let source = canMode && !canGPS ? "CAN" : "GPS"
        let batteryName = universal ? "Carburante stimato" : (canMode ? "Batteria stimata" : "Batteria")
        switch page {
        case .cockpit:
            var result = [
                row("Velocità · " + source, number(speed, "km/h", decimals: 0)),
                row(batteryName, number(battery, "%", decimals: 0)),
                row("Autonomia stimata", number(remaining, "km", decimals: 0)),
                row("Trip", number(gps.tripKm, "km")),
                row("Sorgente dati", liveLink ? (universal ? "GPS" : (canMode ? "CAN attivo" : "BMS attivo")) : "Dati non disponibili")
            ]
            if !universal { result.insert(row("Potenza", number(power.map { $0 / 1000 }, "kW")), at: 3) }
            return result
        case .battery:
            if universal {
                return [row("Carburante stimato", number(fuel, "%", decimals: 0)), row("Autonomia stimata", number(fuelRange, "km", decimals: 0))]
            }
            var result = [
                row(batteryName, number(soc, "%", decimals: 0)),
                row("Autonomia stimata", number(range, "km", decimals: 0)),
                row("Tensione", number(volts, "V")),
                row("Corrente", number(amps, "A")),
                row("Potenza", number(power.map { $0 / 1000 }, "kW"))
            ]
            if canMode {
                result.append(row("Capacità residua stimata", number(estimateLive ? estimate.remainingAh : nil, "Ah")))
            } else {
                result.append(row("Capacità residua", number(snapshot?.remainingAh, "Ah")))
                result.append(row("Temperatura batteria", number(snapshot?.temperatures.max(), "°C")))
            }
            return result
        case .trip:
            let minutes = Int(max(0, gps.movingSeconds) / 60)
            var result = [
                row("Distanza viaggio", number(gps.tripKm, "km")),
                row("Chilometraggio", number(gps.hasOdometer ? gps.totalKm : nil, "km")),
                row("Tempo in movimento", String(format: "%d h %02d min", minutes / 60, minutes % 60)),
                row("Velocità media", number(gps.averageMovingSpeedKmh, "km/h"))
            ]
            if !universal {
                result.append(row("Energia rilevata", number(canMode ? sevcon.consumedKWh : bluetooth.session.dischargedKWh, "kWh", decimals: 2)))
                result.append(row("Energia recuperata", number(canMode ? sevcon.recoveredKWh : bluetooth.session.chargedKWh, "kWh", decimals: 2)))
            }
            return result
        case .connection:
            return [
                row("Modalità", universal ? "GPS universale" : (canMode ? "Sevcon CAN" : "JK BMS")),
                row("Telemetria", liveLink ? "Disponibile" : "Non disponibile"),
                row("Bluetooth", universal ? "Non richiesto" : ((canMode ? sevcon.bluetoothConnected : bluetooth.isConnected) ? "Collegato" : "Scollegato")),
                row("GPS", gps.currentSpeed() != nil ? "Segnale disponibile" : "In attesa di dati")
            ]
        }
    }
}

@MainActor
final class EMTCarPlaySceneDelegate: UIResponder, CPTemplateApplicationSceneDelegate {
    private var controller: CPInterfaceController?
    private var refresh: Task<Void, Never>?
    private var panels: [(EMTCarPlayServices.Page, CPInformationTemplate)] = []
    private var lastValues: [EMTCarPlayServices.Page: [String]] = [:]

    private func makePanel(_ page: EMTCarPlayServices.Page) -> CPInformationTemplate {
        let items = EMTCarPlayServices.shared.items(for: page)
        let panel = CPInformationTemplate(title: page.rawValue, layout: .twoColumn, items: items, actions: [])
        panel.tabTitle = page.rawValue
        panel.tabImage = UIImage(systemName: page.icon)
        return panel
    }

    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didConnect interfaceController: CPInterfaceController) {
        EMTCarPlayServices.shared.connect(scene.session.persistentIdentifier)
        controller = interfaceController
        panels = EMTCarPlayServices.Page.allCases.map { ($0, makePanel($0)) }
        lastValues.removeAll()
        if CPTabBarTemplate.maximumTabCount >= panels.count {
            let root = CPTabBarTemplate(templates: panels.map { $0.1 })
            interfaceController.setRootTemplate(root, animated: false, completion: nil)
        } else {
            // Some head units expose fewer tabs. All four pages remain reachable.
            let buttons = EMTCarPlayServices.Page.allCases.map { page in
                CPGridButton(titleVariants: [page.rawValue],
                             image: UIImage(systemName: page.icon) ?? UIImage(systemName: "info.circle")!) { [weak self] _ in
                    guard let self, let panel = self.panels.first(where: { $0.0 == page })?.1 else { return }
                    self.controller?.pushTemplate(panel, animated: true, completion: nil)
                }
            }
            interfaceController.setRootTemplate(CPGridTemplate(title: "EMT", gridButtons: buttons), animated: false, completion: nil)
        }
        refresh?.cancel()
        refresh = Task { [weak self] in
            while !Task.isCancelled {
                self?.updatePanels()
                do { try await Task.sleep(for: .seconds(2)) } catch { return }
            }
        }
    }

    private func updatePanels() {
        for (page, panel) in panels {
            let next = EMTCarPlayServices.shared.items(for: page)
            let signature = next.map { ($0.title ?? "") + "|" + ($0.detail ?? "") }
            if lastValues[page] != signature {
                panel.items = next
                lastValues[page] = signature
            }
        }
    }

    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didDisconnectInterfaceController interfaceController: CPInterfaceController) {
        refresh?.cancel()
        refresh = nil
        panels.removeAll()
        lastValues.removeAll()
        controller = nil
        EMTCarPlayServices.shared.disconnect(scene.session.persistentIdentifier)
    }
}
#endif
