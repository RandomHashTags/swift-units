
import SwiftUnits
import Testing

@Suite
struct ElectricPotentialTests {
    @Test
    func electricPotentialConversions() {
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
}