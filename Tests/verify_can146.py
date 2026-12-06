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
b.setVoltageReferences(low: 60, high: 73)
precondition(b.voltageProposal(volts: 65) == nil)
b.setVoltageReferences(low: 60, high: 73, mid: 66)
precondition(b.voltageProposal(volts: 66) == 50)
precondition(b.voltageProposal(volts: 74) == nil)
b.setVoltageReferences(low: 60, high: 73, mid: 72.5)
precondition(b.voltageProposal(volts: 72.8) == nil)
b.setVoltageReferences(low: 0, high: 0)
precondition(b.voltageProposal(volts: 65) == nil)
print("OK calibrated interpolation and unavailable range before learning")
''')
    subprocess.run(['swift',str(p)],check=True)
