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

    private func recent(_ date: Date?, seconds: TimeInterval = 5) -> Bool {
        guard let date else { return false }
        let age = Date().timeIntervalSince(date)
        return age >= 0 && age <= seconds
    }
    private func row(_ title: String, _ detail: String) -> CPInformationItem {
        CPInformationItem(title: title, detail: detail)
    }
    func vehicleItems() -> [CPInformationItem] {
        let mode = UserDefaults.standard.string(forKey: "ecojumbo.vehicle.mode") ?? EcoVehicleMode.bms.rawValue
        if mode == EcoVehicleMode.sevcon.rawValue {
            let estimate = sevcon.batteryEstimate
            let live = sevcon.bluetoothConnected && sevcon.telemetryActive && recent(estimate.lastSample)
            let soc = live ? estimate.soc : nil
            return [
                row("Collegamento CAN", live ? "Dati aggiornati" : "Dati non disponibili"),
                row("Batteria stimata", soc.map { String(format: "%.0f %%", $0 * 100) } ?? "—")
            ]
        }
        let live = bluetooth.isConnected && recent(bluetooth.snapshot?.date)
        let snapshot = live ? bluetooth.snapshot : nil
        return [
            row("Collegamento BMS", live ? "Dati aggiornati" : "Dati non disponibili"),
            row("Batteria", snapshot.map { "\($0.soc) %" } ?? "—"),
            row("Tensione", snapshot.map { String(format: "%.1f V", $0.voltage) } ?? "—")
        ]
    }
}

@MainActor
final class EMTCarPlaySceneDelegate: UIResponder, CPTemplateApplicationSceneDelegate {
    private var controller: CPInterfaceController?
    private var details: CPInformationTemplate?
    private var refresh: Task<Void, Never>?

    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didConnect interfaceController: CPInterfaceController) {
        EMTCarPlayServices.shared.connect(scene.session.persistentIdentifier)
        controller = interfaceController
        let status = CPListItem(text: "Stato veicolo", detailText: "Batteria e collegamento")
        status.handler = { [weak self] _, completion in
            guard let self, let controller = self.controller else { completion(); return }
            let template = CPInformationTemplate(title: "Stato veicolo", layout: .twoColumn,
                items: EMTCarPlayServices.shared.vehicleItems(), actions: [])
            self.details = template
            controller.pushTemplate(template, animated: true, completion: { _, _ in completion() })
        }
        let root = CPListTemplate(title: "EMT", sections: [CPListSection(items: [status])])
        interfaceController.setRootTemplate(root, animated: false, completion: nil)
        refresh?.cancel()
        refresh = Task { [weak self] in
            while !Task.isCancelled {
                guard let self else { return }
                if let details = self.details, self.controller?.topTemplate === details {
                    details.items = EMTCarPlayServices.shared.vehicleItems()
                }
                do { try await Task.sleep(for: .seconds(2)) } catch { return }
            }
        }
    }

    func templateApplicationScene(_ scene: CPTemplateApplicationScene,
                                  didDisconnectInterfaceController interfaceController: CPInterfaceController) {
        refresh?.cancel()
        refresh = nil
        details = nil
        controller = nil
        EMTCarPlayServices.shared.disconnect(scene.session.persistentIdentifier)
    }
}
#endif
