
import SwiftUnits
import Testing

@Suite
struct SubstanceTests {
    @Test
    func substanceConversions() {
        var result = SubstanceUnit(type: .mole, value: "1").convertTo(unit: .elementaryEntities)
        var expectedResult = SubstanceUnit(type: .elementaryEntities, value: "602214076000000000000000")
        #expect(result == expectedResult)
        
        result = expectedResult.convertTo(unit: .mole)
        expectedResult = SubstanceUnit(type: .mole, value: "1")
        #expect(result == expectedResult)
    }
}