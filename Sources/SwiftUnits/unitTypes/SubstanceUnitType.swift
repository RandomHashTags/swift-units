
public enum SubstanceUnitType: UnitType {
    public static let category = UnitCategory.substance
    
    case elementaryEntities
    case mole
    
    public var siUnitSymbol: String {
        switch self {
        case .elementaryEntities: return "N"
        case .mole: return "mol"
        }
    }
}
