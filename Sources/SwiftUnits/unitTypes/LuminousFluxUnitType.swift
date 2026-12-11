
public enum LuminousFluxUnitType: UnitType {
    public static let category = UnitCategory.luminousFlux
    
    case lumen
    
    public var siUnitSymbol: String {
        switch self {
        case .lumen: return "lm"
        }
    }
}
