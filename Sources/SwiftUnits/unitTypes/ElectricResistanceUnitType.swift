
public enum ElectricResistanceUnitType: UnitType {
    public static let category = UnitCategory.electricResistance
    
    case ohm
    
    public var siUnitSymbol: String {
        switch self {
        case .ohm: return "Ω"
        }
    }
}
