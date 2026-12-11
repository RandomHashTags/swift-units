
public enum DensityUnitType: UnitType {
    public static let category = UnitCategory.density
    
    case kilogramPerCubicMetre
    case gramPerCubicCentimetre
    
    public var siUnitSymbol: String {
        switch self {
        case .kilogramPerCubicMetre: return "kg/m" + 3.asSuperscript
        case .gramPerCubicCentimetre: return "g/cm" + 3.asSuperscript
        }
    }
}
