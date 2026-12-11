
public enum PressureUnitType: UnitType {
    public static let category = UnitCategory.pressure
    
    case pascal
    case poundPerSquareInch
    case standardAtmosphere
    
    public var siUnitSymbol: String {
        switch self {
        case .pascal: return "Pa"
        case .poundPerSquareInch: return "psi"
        case .standardAtmosphere: return "atm"
        }
    }
}
