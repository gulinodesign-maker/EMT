from pathlib import Path
import tempfile, subprocess
r=Path(__file__).resolve().parents[1]
g=(r/'Ecojumbo/Models/GPSRideManager.swift').read_text()
b=(r/'Ecojumbo/Bluetooth/JKBluetoothManager.swift').read_text()
u=(r/'Ecojumbo/Views/EcojumboRootView.swift').read_text()
model=g.split('// BEGIN TRIP DISTANCE MODEL 151',1)[1].split('// END TRIP DISTANCE MODEL 151',1)[0]
assert 'if usesCANDistance151 {' in g
assert 'tripKm += increment' in g and g.count('tripKm += increment') == 1
assert 'tripRPMSample151 = nil' in b
assert 'gps.observeCANTrip151(sample)' in u and 'gps.refreshTripSource151()' in u
# Regression: state must live in GPSRideManager, not EcoPowerMotionManager.
before, gps = g.split('final class GPSRideManager:', 1)
for declaration in ('private var canTrip151 =', 'private var lastCANSelection151:', 'private var sourceChangedAt151 ='):
    assert declaration in gps and declaration not in before, declaration
with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'main.swift'
    p.write_text('import Foundation\n'+model+'''
var trip = EMTTripDistance151()
let t = Date()
func sample(_ rpm: Double, _ dt: Double) -> EMTRPMSample151 {
    EMTRPMSample151(rpm: rpm, date: t.addingTimeInterval(dt))
}
func step(_ rpm: Double, _ dt: Double, _ circ: Double = 1.5) -> EMTTripDistance151.Increment? {
    trip.ingest(sample(rpm, dt), circumference: circ, now: t.addingTimeInterval(dt))
}
precondition(step(1000,0) == nil)
precondition(abs(step(1000,1)!.km - 0.025) < 1e-10)
precondition(step(1000,1) == nil)
precondition(step(1000,8) == nil)
precondition(abs(step(-1000,9)!.km - 0.025) < 1e-10)
precondition(step(1000,10,1.6) == nil)
trip.reset()
precondition(step(0,11) == nil)
precondition(step(0,12) == nil)
precondition(trip.ingest(sample(1000,12), circumference:1.5, now:t.addingTimeInterval(17)) == nil)
precondition(step(1000,18) == nil)
precondition(trip.ingest(nil, circumference:1.5, now:t.addingTimeInterval(19)) == nil)
precondition(step(1000,20) == nil)
''')
    subprocess.run(['swift',str(p)],check=True)
print('OK 151: RPM distance, persistence path, duplicate/gap rejection, source selection')
