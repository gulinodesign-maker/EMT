from pathlib import Path
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
c=(r/'Ecojumbo/Views/CockpitComponents.swift').read_text()
assert 'EMTSevconReader' in b and 'Task.sleep(for: .milliseconds(100))' in b
assert '0x06, 0x01, 0, 0x40' in b and 'identità' not in '' 
assert 'if vehicleMode != EcoVehicleMode.universal.rawValue' in c and '.disabled(!isCAN)' in c
assert 'showsCANRPM: isCAN' in c and 'speed: selectedSpeed' in c
print('OK CAN 142: read-only integration structure')
