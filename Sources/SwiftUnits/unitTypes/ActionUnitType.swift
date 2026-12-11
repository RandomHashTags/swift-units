
public enum ActionUnitType: UnitType {
    public static let category = UnitCategory.action
    
    case jouleSecond
    
    public var siUnitSymbol: String {
        switch self {
        case .jouleSecond: return "J*s"
        }
    }
}