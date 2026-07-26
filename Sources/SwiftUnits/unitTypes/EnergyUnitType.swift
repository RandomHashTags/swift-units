
public enum EnergyUnitType: UnitType {
    public static let category = UnitCategory.energy
    
    case electronvolt
    case joule
    
    public var symbol: String {
        switch self {
        case .joule: return "J"
        case .electronvolt: return "eV"
        }
    }
}
