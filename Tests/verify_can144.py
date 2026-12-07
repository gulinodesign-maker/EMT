from pathlib import Path
import tempfile, subprocess, shutil
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
c=(r/'Ecojumbo/Views/CockpitComponents.swift').read_text()
u=(r/'Ecojumbo/Views/OtherViews.swift').read_text()
model=b.split('// BEGIN CAN BATTERY MODEL 144',1)[1].split('// END CAN BATTERY MODEL 144',1)[0]
assert 'batteryEstimate.soc' in c and 'batteryEstimate.remainingKm' in c
assert 'CANSetupAction(title: "Pieno"' in u and 'Sincronizza carica parziale' in u
assert 'updateBattery(amps: amps, now: now)' in b
assert 'UserDefaults.standard.set(data, forKey: Self.batteryKey)' in b
assert 'if dt > 0 && dt <= 2.5' in b
assert 'CBPeripheral' not in model and '0x5000' not in model
assert 'CURRENT_PROJECT_VERSION = 149;' in (r/'Ecojumbo.xcodeproj/project.pbxproj').read_text()
swift=shutil.which('swift')
assert swift, 'Swift runtime required'
with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'main.swift'
    p.write_text('import Foundation\n'+model+'''
var b = EMTBatteryEstimate()
let t = Date()
func near(_ x: Double?, _ y: Double) { precondition(x.map { abs($0-y) < 0.00001 } == true) }
precondition(b.valid && b.soc == nil && b.remainingKm == nil)
b.synchronize(percent: 100, at: t)
near(b.remainingAh, 45); precondition(b.remainingKm == nil)
for _ in 0..<1800 { b.integrateCharge(amps: 9, seconds: 2, at: t) }
near(b.remainingAh, 36)
for _ in 0..<900 { b.integrateCharge(amps: -4, seconds: 2, at: t) }
near(b.remainingAh, 38)
b.integrateCharge(amps: 90, seconds: 3600, at: t)
near(b.remainingAh, 38)
b.observeRest(volts: 69, at: t.addingTimeInterval(600), previous: (65, t))
precondition(b.possibleCharge && b.uncertainCoverage)
near(b.remainingAh, 38)
for _ in 0..<2000 { b.integrateRange(watts: 2160, km: 0.01, seconds: 1) }
near(b.learnedWhPerKm, 60); near(b.remainingKm, 33.5)
let data = try JSONEncoder().encode(b)
let restored = try JSONDecoder().decode(EMTBatteryEstimate.self, from: data)
near(restored.remainingAh, 38); near(restored.learnedWhPerKm, 60)
b.synchronize(percent: 50, at: t)
near(b.remainingAh, 22.5)
precondition(!b.possibleCharge && !b.uncertainCoverage)
b.configure(nominal: 206, usable: 190, volts: 64, chemistry: "LiFePO4", consumption: 54, reserve: 10)
precondition(b.valid && b.soc == nil && b.learnedWhPerKm == nil)
b.synchronize(percent: 0, at: t)
b.integrateCharge(amps: 100, seconds: 2, at: t)
near(b.remainingAh, 0)
b.synchronize(percent: 100, at: t)
b.integrateCharge(amps: -100, seconds: 2, at: t)
near(b.remainingAh, 190)
print("OK: SOC integration, regen, gaps, persistence, voltage warning, consumption and pack reset")
''')
    subprocess.run([swift,str(p)],check=True)
print('OK 144: battery estimation isolated from CAN writes')
