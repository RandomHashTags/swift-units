
public enum LuminousFluxUnitType: UnitType {
    public static let category = UnitCategory.luminousFlux
    
    case lumen
    
    public var symbol: String {
        switch self {
        case .lumen: return "lm"
        }
    }
}
