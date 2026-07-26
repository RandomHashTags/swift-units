
public enum IlluminanceUnitType: UnitType {
    public static let category = UnitCategory.illuminance
    
    case lux
    case phot
    case footCandle
    
    public var symbol: String {
        switch self {
        case .lux: return "lx"
        case .phot: return "ph"
        case .footCandle: return "fc"
        }
    }
}