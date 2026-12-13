import Foundation

@main struct CockpitBarMathTests {
    static func main() {
        func near(_ a: Double?, _ b: Double) -> Bool { a.map { abs($0-b) < 0.00001 } ?? false }
        assert(near(CockpitBarMath.unit(78, maximum: 100), 0.78))
        assert(near(CockpitBarMath.unit(66.4, minimum: 50, maximum: 73), 16.4/23))
        assert(near(CockpitBarMath.unit(104, maximum: 200), 0.52))
        assert(near(CockpitBarMath.unit(2.6, maximum: 5), 0.52))
        assert(near(CockpitBarMath.unit(12.4, maximum: 100), 0.124))
        assert(near(CockpitBarMath.odometerCycle(1285, cycle: 1000), 0.285))
        assert(near(CockpitBarMath.unit(0, maximum: 100), 0.0))
        assert(near(CockpitBarMath.unit(-10, maximum: 100), 0.0))
        assert(near(CockpitBarMath.unit(120, maximum: 100), 1.0))
        assert(CockpitBarMath.unit(nil, maximum: 100) == nil)
        assert(CockpitBarMath.unit(Double.nan, maximum: 100) == nil)
        assert(CockpitBarMath.unit(70, maximum: 0) == nil)
        assert(CockpitBarMath.odometerCycle(nil, cycle: 1000) == nil)
        assert(CockpitBarMath.odometerCycle(100, cycle: 0) == nil)
        assert(near(CockpitBarMath.signedPowerFraction(2500, drawKW: 10, regenKW: 5), 0.25))
        assert(near(CockpitBarMath.signedPowerFraction(-2500, drawKW: 10, regenKW: 5), -0.5))
        assert(near(CockpitBarMath.signedPowerFraction(20_000, drawKW: 10, regenKW: 5), 1))
        assert(near(CockpitBarMath.signedPowerFraction(-8000, drawKW: 10, regenKW: 5), -1))
        assert(near(CockpitBarMath.signedPowerFraction(0, drawKW: 10, regenKW: 5), 0))
        assert(CockpitBarMath.signedPowerFraction(nil, drawKW: 10, regenKW: 5) == nil)
        assert(CockpitBarMath.signedPowerFraction(.nan, drawKW: 10, regenKW: 5) == nil)
        assert(CockpitBarMath.signedPowerFraction(-1000, drawKW: 10, regenKW: 0) == nil)
        assert(CockpitBarMath.signedPowerFraction(1000, drawKW: .infinity, regenKW: 5) == nil)
        print("OK — barre, potenza bidirezionale, saturazione, misura mancante")
    }
}
