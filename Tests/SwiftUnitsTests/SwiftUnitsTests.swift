
@testable import SwiftUnits
import Testing

// https://www.calculateme.com
// https://www.calculatorsoup.com
@Suite
struct SwiftUnitsTests {

    @Test
    func test_conversion_electric_potential() {
        var result = ElectricPotentialUnit(type: .volt, value: "1").convertTo(unit: .statvolt)
        var expectedResult = ElectricPotentialUnit(type: .statvolt, value: "0.0033356409519815")
        #expect(result == expectedResult)
        
        /*result = expectedResult.convertTo(unit: .abvolt)
        expectedResult = ElectricPotentialUnit(type: .abvolt, value: "100000000")
        #expect(result == expectedResult)
        #expect(result.description == expectedResult.description, "\(result.value.description + ";" + expectedResult.value.description)")*/
        
        result = expectedResult.convertTo(unit: .volt)
        expectedResult = ElectricPotentialUnit(type: .volt, value: "1")
        #expect(result == expectedResult)
    }

    @Test
    func test_conversion_density() {
        var result = DensityUnit(type: .gramPerCubicCentimetre, value: "1").convertTo(unit: .kilogramPerCubicMetre)
        var expectedResult = DensityUnit(type: .kilogramPerCubicMetre, value: "1000")
        #expect(result == expectedResult)
        
        result = expectedResult.convertTo(unit: .gramPerCubicCentimetre)
        expectedResult = DensityUnit(type: .gramPerCubicCentimetre, value: "1")
        #expect(result == expectedResult)
    }

    @Test
    func test_conversion_frequency() {
        var result = FrequencyUnit(type: .hertz, value: "1").convertTo(unit: .wavelength)
        var expectedResult = FrequencyUnit(type: .wavelength, value: "299792458")
        #expect(result == expectedResult)
        
        result = expectedResult.convertTo(unit: .hertz)
        expectedResult = FrequencyUnit(type: .hertz, value: "1")
        #expect(result == expectedResult)
    }

    @Test
    func test_conversion_substance() {
        var result = SubstanceUnit(type: .mole, value: "1").convertTo(unit: .elementaryEntities)
        var expectedResult = SubstanceUnit(type: .elementaryEntities, value: "602214076000000000000000")
        #expect(result == expectedResult)
        
        result = expectedResult.convertTo(unit: .mole)
        expectedResult = SubstanceUnit(type: .mole, value: "1")
        #expect(result == expectedResult)
    }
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
        expectedResult = TemperatureUnit(type: .celsius, value: TemperatureUnit.FloatType.zero)
        #expect(result == expectedResult)
    }*/
}