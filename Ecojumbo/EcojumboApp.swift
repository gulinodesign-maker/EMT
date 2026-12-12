import SwiftUI
import UIKit


// La Home GPS rimane esclusivamente landscape. Le altre cinque sezioni
// supportano anche portrait. UIKit applica la maschera ad ogni transizione:
// l'abilitazione generale nel plist non deve sbloccare il tachimetro.
@MainActor
enum EcojumboOrientationPolicy {
    private(set) static var cockpitOnly = true

    static var supported: UIInterfaceOrientationMask {
        cockpitOnly ? .landscape : .allButUpsideDown
    }

    static func update(for tab: EcoTab, force: Bool = false) {
        let newCockpitOnly = tab == .gps
        guard force || cockpitOnly != newCockpitOnly else { return }
        cockpitOnly = newCockpitOnly

        for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
            guard scene.session.role == .windowApplication, scene.activationState != .background else { continue }
            for window in scene.windows {
                window.rootViewController?.setNeedsUpdateOfSupportedInterfaceOrientations()
            }
            let mask = supported
            scene.requestGeometryUpdate(.iOS(interfaceOrientations: mask)) { error in
                NSLog("Ecojumbo orientation request denied: %@", error.localizedDescription)
            }
        }
    }
}

@MainActor
final class EcojumboOrientationAppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        EcojumboOrientationPolicy.supported
    }
}

@main
struct EcojumboApp: App {
    @UIApplicationDelegateAdaptor(EcojumboOrientationAppDelegate.self) private var orientationDelegate
    @Environment(\.scenePhase) private var scenePhase
    #if EMT_CARPLAY
    @StateObject private var bluetooth = EMTCarPlayServices.shared.bluetooth
    @StateObject private var gps = EMTCarPlayServices.shared.gps
    @StateObject private var sevcon = EMTCarPlayServices.shared.sevcon
    #else
    @StateObject private var bluetooth = JKBluetoothManager()
    @StateObject private var gps = GPSRideManager()
    @StateObject private var sevcon = EMTSevconReader()
    #endif
    @AppStorage("ecojumbo.vehicle.mode") private var vehicleMode = EcoVehicleMode.bms.rawValue
    @StateObject private var powerMotion = EcoPowerMotionManager()
    @State private var resumeCANAfterBackground = false

    var body: some Scene {
        WindowGroup {
            EcojumboRootView()
                .environmentObject(bluetooth)
                .environmentObject(gps)
                .environmentObject(sevcon)
                .environmentObject(powerMotion)
                .onAppear {
                    UIApplication.shared.isIdleTimerDisabled = true
                    powerMotion.start()
                    if vehicleMode == EcoVehicleMode.sevcon.rawValue && scenePhase == .active && !sevcon.active { sevcon.start() }
                }
                .onChange(of: vehicleMode) { _, mode in
                    if mode == EcoVehicleMode.sevcon.rawValue {
                        if scenePhase == .active { sevcon.start() }
                    } else { resumeCANAfterBackground = false; sevcon.stop() }
                }
                .onChange(of: scenePhase) { _, phase in
                    UIApplication.shared.isIdleTimerDisabled = (phase == .active)
                    if phase == .active {
                        gps.retryLocation()
                        powerMotion.start()
                        if vehicleMode == EcoVehicleMode.sevcon.rawValue && resumeCANAfterBackground {
                            resumeCANAfterBackground = false
                            sevcon.start()
                        }
                    } else if phase == .background {
                        powerMotion.stop()
                        #if EMT_CARPLAY
                        if EMTCarPlayServices.shared.isConnected { return }
                        #endif
                        resumeCANAfterBackground = sevcon.active && !sevcon.terminal && sevcon.accessLevel == 4
                        sevcon.stop()
                    } else {
                        powerMotion.stop()
                    }
                }
                .onDisappear {
                    UIApplication.shared.isIdleTimerDisabled = false
                    powerMotion.stop()
                    #if EMT_CARPLAY
                    if EMTCarPlayServices.shared.isConnected { return }
                    #endif
                    sevcon.stop()
                }
        }
    }
}
