from pathlib import Path
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
c=(r/'Ecojumbo/Views/CockpitComponents.swift').read_text()
assert 'EMTSevconReader' in b and 'Task.sleep(for: .milliseconds(100))' in b
assert '0x06, 0x01, 0] + payload' in b and 'payload = [0x40,' in b 
assert 'if vehicleMode != EcoVehicleMode.universal.rawValue' in c and '.disabled(!isCAN)' in c
assert 'showsCANRPM: isCAN' in c and 'speed: selectedSpeed' in c
print('OK CAN cockpit integration structure')
