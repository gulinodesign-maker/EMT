from pathlib import Path
r=Path(__file__).resolve().parents[1]
u=(r/'Ecojumbo/Views/OtherViews.swift').read_text()
s=u.split('// MARK: - CAN 145:',1)[1].split('struct EcoSettingsView: View {',1)[0]
assert 'foregroundStyle(Color.white)' in s and '.symbolRenderingMode(.monochrome)' in s
assert '@State private var showDiagnostics = false' in s
assert '@State private var showBatteryParameters = false' in s
assert 'DisclosureGroup(isExpanded: $showDiagnostics)' in s
assert 'DisclosureGroup(isExpanded: $showBatteryParameters)' in s
assert 'sevcon.synchronizeBattery(percent: targetPercent)' in s
assert 'sevcon.connectController()' in s and 'sevcon.start(autoConnect: false)' in s
assert 'CANConnectionSettings()\n                CANBatteryEstimateSettings()' in u
assert 'Section("SEVCON CAN · Waveshare")' not in u
assert 'CURRENT_PROJECT_VERSION = 146;' in (r/'Ecojumbo.xcodeproj/project.pbxproj').read_text()
print('OK 145: compact CAN settings, monochrome white icons, collapsible diagnostics')
