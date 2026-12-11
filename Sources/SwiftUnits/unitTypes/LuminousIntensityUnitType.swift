
public enum LuminousIntensityUnitType: UnitType {
    public static let category = UnitCategory.luminousIntensity
    
    case candela
    
    public var siUnitSymbol: String {
        switch self {
        case .candela: return "cd"
        }
    }
}
