from pathlib import Path
r=Path(__file__).resolve().parents[1]
u=(r/'Ecojumbo/Views/OtherViews.swift').read_text()
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
s=u.split('private struct CANBatteryEstimateSettings: View {',1)[1].split('private struct CANDiagnosticSettings:',1)[0]
row=s.split('HStack(spacing: 8) {',2)[-1].split('.listRowSeparator(.hidden)',1)[0]
assert all(x in row for x in ('title: "Pieno"', 'title: "Sincronizza %"', 'title: "Stima auto"'))
assert 'Riferimento 0%' not in s and 'Riferimento 50%' not in s and 'Riferimento 100%' not in s
assert 'Capacità batteria' in s and 'Capacità nominale' not in s
assert 'batteryEstimate.learnVoltage(volts: voltage)' in b
assert '.frame(height: 58)' in u and '.foregroundStyle(Color.white)' in u
assert 'CURRENT_PROJECT_VERSION = 148;' in (r/'Ecojumbo.xcodeproj/project.pbxproj').read_text()
print('OK 147: one-line controls and simplified self-learning SOC')
