
public enum ElectricCurrentUnitType: UnitType {
    public static let category = UnitCategory.electricCurrent
    
    /// AKA an `amp`
    case ampere
    
    public var siUnitSymbol: String {
        switch self {
        case .ampere: return "A"
        }
    }
}
