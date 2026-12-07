from pathlib import Path
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text().split('// EMT 143:',1)[1]
a=(r/'Ecojumbo/EcojumboApp.swift').read_text()
u=(r/'Ecojumbo/Views/OtherViews.swift').read_text()
assert 'statusAck = true; stage = 0; return' in b
assert 'firmware == Array("UK0319A44".utf8) + [0]' in b
assert 'accessLevel == 4' in b and 'loginAttempted' in b
assert 'index == 0x5000, sub == 3' in b and 'index == 0x5000, sub == 2' in b
assert b.count('payload = [0x2B,') == 2
assert '0x06, 0x01, 0] + payload' in b
assert 'private func request(' in b and 'uncertainLogin' in b
assert 'sevcon.toggleSession()' in u and 'sevcon.sessionButtonTitle' in u
assert 'sevcon.start()' in a and 'resumeCANAfterBackground = false; sevcon.stop()' in a
assert 'CURRENT_PROJECT_VERSION = 151;' in (r/'Ecojumbo.xcodeproj/project.pbxproj').read_text()
print('OK 143: source structure, fixed session authentication only, automatic CAN mode')
