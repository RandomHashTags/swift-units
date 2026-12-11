
import SwiftUnits
import Testing

@Suite
struct FrequencyTests {
    @Test
    func frequencyConversions() {
        var result = FrequencyUnit(type: .hertz, value: "1").convertTo(unit: .wavelength)
        var expectedResult = FrequencyUnit(type: .wavelength, value: "299792458")
        #expect(result == expectedResult)
        
        result = expectedResult.convertTo(unit: .hertz)
        expectedResult = FrequencyUnit(type: .hertz, value: "1")
        #expect(result == expectedResult)
    }
}