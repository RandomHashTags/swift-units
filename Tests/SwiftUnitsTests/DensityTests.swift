
import SwiftUnits
import Testing

@Suite
struct DensityTests {
    @Test
    func densityConversions() {
        var result = DensityUnit(type: .gramPerCubicCentimetre, value: "1").convertTo(unit: .kilogramPerCubicMetre)
        var expectedResult = DensityUnit(type: .kilogramPerCubicMetre, value: "1000")
        #expect(result == expectedResult)
        
        result = expectedResult.convertTo(unit: .gramPerCubicCentimetre)
        expectedResult = DensityUnit(type: .gramPerCubicCentimetre, value: "1")
        #expect(result == expectedResult)
    }
}