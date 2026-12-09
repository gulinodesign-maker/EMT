from pathlib import Path
import plistlib
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
u=(r/'Ecojumbo/Views/CockpitComponents.swift').read_text()
p=(r/'Ecojumbo.xcodeproj/project.pbxproj').read_text()
assert p.count('CURRENT_PROJECT_VERSION = 152;') == 2
assert 'parameters.requiredInterfaceType = .wifi' in b and 'ECOJUMBO-CAN WIFI/1' in b
assert 'pending == id, b[5] == 0' in b and 'self.generation == g' in b
assert 'if canWiFi152 { wifi152.send(bytes); return }' in b
assert 'processWriteAck152(error)' in b and 'processBridgeData152(data)' in b
assert 'sevcon.connectUsing152(true)' in u and 'sevcon.connectUsing152(false)' in u
assert 'NSLocalNetworkUsageDescription' in plistlib.loads((r/'Ecojumbo/Info.plist').read_bytes())
print('OK static wiring Wi-Fi 152; not an Xcode or hardware test')
