
public enum ForceUnitType: UnitType {
    public static let category = UnitCategory.force
    
    case newton
    
    public var symbol: String {
        switch self {
        case .newton: return "N"
        }
    }
}
