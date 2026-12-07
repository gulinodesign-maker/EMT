from pathlib import Path
import tempfile, subprocess
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
model=b.split('// BEGIN CAN BATTERY MODEL 144',1)[1].split('// END CAN BATTERY MODEL 144',1)[0]
assert b.index('batteryEstimate.seedSOC(volts: voltage, at: now)') < b.index('guard abs(rpm) <= 1 else { invalidateRest')
with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'main.swift'
    p.write_text('import Foundation\n'+model+'''
var b = EMTBatteryEstimate()
let t = Date()
precondition(!b.seedSOC(volts: 66, at: t))
b.configure(nominal: 206, usable: 206, volts: 64, chemistry: "LiFePO4", consumption: 54, reserve: 10, series: 20)
precondition(b.soc == nil && b.learnedVoltagePoints == nil)
precondition(b.seedSOC(volts: 66, at: t))
precondition(abs(b.soc! - 0.55) < 0.00001 && b.provisionalSOC == true)
b.learnVoltage(volts: 66)
precondition(b.learnedVoltagePoints == nil)
let prior = b.soc!
b.integrateCharge(amps: 100, seconds: 2, at: t)
precondition(b.soc! < prior)
b.integrateCharge(amps: -100, seconds: 2, at: t)
precondition(abs(b.soc! - prior) < 0.00001)
precondition(b.refineSOC(volts: 67, at: t))
precondition(b.soc! > prior && b.soc! <= prior + 0.030001)
let restored = try JSONDecoder().decode(EMTBatteryEstimate.self, from: JSONEncoder().encode(b))
precondition(restored.soc == b.soc && restored.provisionalSOC == true)
b.synchronize(percent: 80, at: t)
precondition(b.provisionalSOC == false && !b.refineSOC(volts: 64, at: t))
b.learnVoltage(volts: 67)
precondition(b.learnedVoltagePoints?.count == 1)
b.configure(nominal: 206, usable: 206, volts: 64, chemistry: "LiFePO4", consumption: 54, reserve: 10, series: 19)
precondition(b.soc == nil && b.learnedVoltagePoints == nil)
precondition(!b.seedSOC(volts: 120, at: t))
print("OK: immediate seed, charge/regen, bounded corrections, persistence, trusted anchor, pack reset")
''')
    subprocess.run(['swift',str(p)],check=True)
