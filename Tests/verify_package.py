from pathlib import Path
import json, subprocess
root = Path(__file__).resolve().parents[1]
pbx = (root / 'Ecojumbo.xcodeproj/project.pbxproj').read_text()
files = list((root / 'Ecojumbo').rglob('*.swift'))
assert len(files) >= 6, files
for file in files:
    assert file.name in pbx, file
assert 'it.ecojumbo.battery' in pbx
assert 'TARGETED_DEVICE_FAMILY = 1;' in pbx
assert 'INFOPLIST_FILE = Ecojumbo/Info.plist' in pbx
assert 'NSBluetoothAlwaysUsageDescription' in (root / 'Ecojumbo/Info.plist').read_text()
assert '0x96' in (root / 'Ecojumbo/Models/JKProtocol.swift').read_text()
assert '0x97' in (root / 'Ecojumbo/Models/JKProtocol.swift').read_text()
assert '0x96' in (root / 'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
assert '0x97' in (root / 'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
assert 'EMTSevconReader' in (root / 'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
# Build 143: check that CAN session authentication is narrowly constrained.
import runpy
runpy.run_path(str(root / 'Tests/verify_can143.py'))
runpy.run_path(str(root / 'Tests/verify_can144.py'))
runpy.run_path(str(root / 'Tests/verify_can145.py'))
runpy.run_path(str(root / 'Tests/verify_can146.py'))
runpy.run_path(str(root / 'Tests/verify_can147.py'))
runpy.run_path(str(root / 'Tests/verify_can148.py'))
runpy.run_path(str(root / 'Tests/verify_can149.py'))
assert (root / 'Ecojumbo/Assets.xcassets/AppIcon.appiconset/AppIcon.png').stat().st_size > 10000
iconmeta = json.loads((root / 'Ecojumbo/Assets.xcassets/AppIcon.appiconset/Contents.json').read_text())
assert iconmeta['images'][0]['size'] == '1024x1024'
print('OK — project files, Info.plist, privacy, icon, iPhone target, read-only commands')

runpy.run_path(str(root / 'Tests/verify_can150.py'))

runpy.run_path(str(root / 'Tests/verify_trip151.py'))
