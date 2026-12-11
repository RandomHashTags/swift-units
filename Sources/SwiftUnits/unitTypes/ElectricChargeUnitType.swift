
public enum ElectricChargeUnitType: UnitType {
    public static let category = UnitCategory.electricCharge
    
    case coulomb
    
    public var siUnitSymbol: String {
        switch self {
        case .coulomb: return "C"
        }
    }
}
