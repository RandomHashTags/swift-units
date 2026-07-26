
public enum ElectricResistanceUnitType: UnitType {
    public static let category = UnitCategory.electricResistance
    
    case ohm
    
    public var symbol: String {
        switch self {
        case .ohm: return "Ω"
        }
    }
}
