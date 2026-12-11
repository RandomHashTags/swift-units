
public enum ElectricPotentialUnitType: UnitType {
    public static let category = UnitCategory.electricPotential
    
    case abvolt
    case volt
    case statvolt
    
    public var siUnitSymbol: String {
        switch self {
        case .abvolt: return "abV"
        case .volt: return "V"
        case .statvolt: return "statV"
        }
    }
}
