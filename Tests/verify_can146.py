from pathlib import Path
import tempfile, subprocess
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
u=(r/'Ecojumbo/Views/OtherViews.swift').read_text()
c=(r/'Ecojumbo/Views/CockpitComponents.swift').read_text()
assert '.pickerStyle(.wheel)' in u and 'Stima automatica' in u
assert 'Stepper(String(format: "Consumo iniziale' not in u
assert 'Text("PIENO")' in c and 'if isCAN { sevcon.synchronizeBattery(percent: 100) }' in c
assert 'applyAutomaticSOC' in b and 'batteryEstimate.uncertainCoverage = true' in b
model=b.split('// BEGIN CAN BATTERY MODEL 144',1)[1].split('// END CAN BATTERY MODEL 144',1)[0]
with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'main.swift'
    p.write_text('import Foundation\n'+model+'''
var b = EMTBatteryEstimate()
b.synchronize(percent: 100, at: Date())
precondition(b.remainingKm == nil)
precondition(b.voltageProposal(volts: 65) == nil)
b.configure(nominal: 5, usable: 5, volts: 72, chemistry: "LiFePO4", consumption: 54, reserve: 10)
b.synchronize(percent: 100, at: Date())
b.learnVoltage(volts: 73)
precondition(b.voltageProposal(volts: 66) == nil)
b.synchronize(percent: 50, at: Date())
b.learnVoltage(volts: 66)
precondition(b.voltageProposal(volts: 69.5) == 75)
precondition(b.voltageProposal(volts: 74) == nil)
b.synchronize(percent: 0, at: Date())
b.uncertainCoverage = true
b.learnVoltage(volts: 60)
precondition(b.learnedVoltagePoints?.count == 2)
b.configure(nominal: 6, usable: 6, volts: 72, chemistry: "LiFePO4", consumption: 54, reserve: 10)
precondition(b.learnedVoltagePoints == nil)
b.synchronize(percent: 100, at: Date())
b.learnVoltage(volts: 67)
b.synchronize(percent: 50, at: Date())
b.learnVoltage(volts: 66.8)
precondition(b.voltageProposal(volts: 66.9) == nil)
print("OK automatically learned interpolation, coverage and flat-curve rejection")
''')
    subprocess.run(['swift',str(p)],check=True)
