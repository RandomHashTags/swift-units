
public enum MassUnitType: UnitType {
    public static let category = UnitCategory.mass
    
    case dalton
    case gram
    case ounce
    case pound
    case tonne
    
    public var siUnitSymbol: String {
        switch self {
        case .dalton: return "Da"
        case .gram: return "g"
        case .ounce: return "oz"
        case .pound: return "lb"
        case .tonne: return "t"
        }
    }
}
