
public enum ElectricPowerUnitType: UnitType {
    public static let category = UnitCategory.electricPower
    
    //case horsepower_boiler // TODO: support
    //case horsepower_electrical
    //case horsepower_hydraulic
    //case horsepower_mechanical
    //case horsepower_metric
    case watt
    
    public var siUnitSymbol: String {
        switch self {
        //case .horsepower_boiler: return "hp(S)"
        //case .horsepower_hydraulic: return "hp(H)"
        //case .horsepower_electrical: return "hp(E)"
        //case .horsepower_mechanical: return "hp(I)"
        //case .horsepower_metric: return "hp(M)"
        case .watt: return "W"
        }
    }
}
