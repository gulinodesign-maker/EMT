from pathlib import Path
import tempfile, subprocess
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
u=(r/'Ecojumbo/Views/OtherViews.swift').read_text()
model=b.split('// BEGIN REST COUNTDOWN 149',1)[1].split('// END REST COUNTDOWN 149',1)[0]
assert 'restWindow' not in b
assert 'updateRestCountdown(now: now)' in b
assert 'guard lastRestCurrentAt != ct' in b
assert 'ProgressView(value: Double(60 - sevcon.autoEstimateSeconds), total: 60)' in u
assert 'sevcon.startAutomaticSOC()' in u and 'sevcon.cancelAutomaticSOC()' in u
assert 'batteryEstimate.seedSOC(volts: voltage, at: now)' in b
assert 'batteryEstimate.refineSOC(volts: mean, at: now)' in b
assert 'CURRENT_PROJECT_VERSION = 150;' in (r/'Ecojumbo.xcodeproj/project.pbxproj').read_text()
with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'main.swift'
    p.write_text('import Foundation\n'+model+'''
var w = EMTRestCountdown()
for i in 0..<60 {
    precondition(!w.sample(at: Double(i), volts: 65 + Double(i % 3) * 0.1))
}
precondition(w.elapsed == 59)
precondition(w.sample(at: 60, volts: 65.2))
precondition(w.elapsed == 60)
precondition(abs(w.averageVoltage! - 65.1) < 0.1)
w.reset()
precondition(!w.sample(at: 10, volts: 65))
precondition(!w.sample(at: 10, volts: 65.1))
precondition(w.elapsed == 0)
precondition(!w.sample(at: 12, volts: 65.1))
precondition(w.elapsed == 2)
precondition(!w.sample(at: 16, volts: 65))
precondition(w.elapsed == 0)
precondition(!w.sample(at: 17, volts: 65.7))
precondition(w.elapsed == 0)
precondition(!w.sample(at: 18, volts: .nan))
precondition(w.averageVoltage == nil)
print("OK: 60 seconds, duplicate rejection, reset on gaps and voltage drift")
''')
    subprocess.run(['swift',str(p)],check=True)
print('OK 149: automatic countdown and truthful result')
