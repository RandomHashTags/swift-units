
public enum MagneticInductionUnitType: UnitType {
    public static let category = UnitCategory.magneticInduction
    
    case gauss
    case tesla
    
    public var symbol: String {
        switch self {
        case .gauss: return "G"
        case .tesla: return "T"
        }
    }
}
