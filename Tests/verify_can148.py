from pathlib import Path
r=Path(__file__).resolve().parents[1]
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text().split('// EMT 143:',1)[1]
u=(r/'Ecojumbo/Views/OtherViews.swift').read_text()
c=(r/'Ecojumbo/Views/CockpitComponents.swift').read_text()
a=(r/'Ecojumbo/EcojumboApp.swift').read_text()
s=u.split('private struct CANConnectionSettings: View {',1)[1].split('private struct CANValueWheel:',1)[0]
assert s.count('Button {') == 1
assert 'sevcon.toggleSession()' in s and 'sevcon.sessionButtonTitle' in s
assert 'Button { sevcon.toggleSession() }' in c and 'showsCAN: isCAN' in c
assert 'guard accessLevel == 4, firmwarePhase == 3' in b
assert 'verified && firmwareOK && accessLevel == 4' in b
assert 'guard verified, firmwareOK, loginAttempted, accessLevel == 0' in b
assert b.count('payload = [0x2B,') == 2
assert 'firmwareLength.map({ firmware.count == $0 })' in b
assert 'firmware == Array("UK0319A44".utf8) + [0]' in b
assert 'guard !active || terminal else { return }' in b
assert 'terminal = !reconnect || uncertainLogin' in b
assert 'resumeCANAfterBackground = sevcon.active && !sevcon.terminal && sevcon.accessLevel == 4' in a
assert 'CURRENT_PROJECT_VERSION = 150;' in (r/'Ecojumbo.xcodeproj/project.pbxproj').read_text()
print('OK 148: single session action, authenticated telemetry, guarded reconnect, firmware validation')
