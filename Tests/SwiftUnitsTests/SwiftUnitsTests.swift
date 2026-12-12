
@testable import SwiftUnits
import Testing

// https://www.calculateme.com
// https://www.calculatorsoup.com
@Suite
struct SwiftUnitsTests {
}

extension SwiftUnitsTests {
    @Test
    func bruh() {
        print("\(MemoryLayout<ActionUnit>.size),\(MemoryLayout<ActionUnit>.stride),\(MemoryLayout<ActionUnit>.alignment)")
    }
}

// MARK: mass
extension SwiftUnitsTests {
    /*
    @Test
    func test_conversion_mass() {
        var result = MassUnit(type: .gram, value: "1000000").convertTo(unit: .tonne)
        var expectedResult = MassUnit(type: .tonne, value: "1")
        #expect(result == expectedResult)
        
        result = expectedResult.convertTo(unit: .gram)
        expectedResult = MassUnit(type: .gram, value: "1000000")
        #expect(result == expectedResult)
    }

    @Test
    func test_conversion_mass_to_energy() {
        let kilogram_to_joules = MassUnit(prefix: .kilo, type: .gram, value: "1").toEnergy()
        #expect(kilogram_to_joules == EnergyUnit(type: .joule, value: "89875517873681764"))
        
        let kilogram_to_electronvolt = kilogram_to_joules.convertTo(unit: .electronvolt)
        #expect(kilogram_to_electronvolt == EnergyUnit(type: .electronvolt, value: "560958884538931987162813850074640384"))
        
        let electronvolt_to_mass = kilogram_to_electronvolt.toMass()
        #expect(electronvolt_to_mass == MassUnit(prefix: .kilo, type: .gram, value: "1"), "joule_to_mass=\(electronvolt_to_mass)")
    }*/
}

// MARK: temperature
extension SwiftUnitsTests {
    /*
    @Test
    func test_conversion_temperature() {
        var result = TemperatureUnit(type: .fahrenheit, value: "-40").convertTo(unit: .celsius)
        var expectedResult = TemperatureUnit(type: .celsius, value: "-40")
        #expect(result == expectedResult)
        
        result = TemperatureUnit(type: .fahrenheit, value: "32").convertTo(unit: .celsius)
        expectedResult = TemperatureUnit(type: .celsius, value: TemperatureUnit.ValuePrecisionType.zero)
        #expect(result == expectedResult)
    }*/
}