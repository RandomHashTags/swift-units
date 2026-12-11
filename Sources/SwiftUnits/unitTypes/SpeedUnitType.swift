
public enum SpeedUnitType: UnitType {
    public static let category = UnitCategory.speed
    
    case metrePerSecond
    case kilometrePerHour
    case milePerHour
    case knot
    case footPerSecond
    
    public var siUnitSymbol: String {
        switch self {
        case .metrePerSecond: return "m/s"
        case .kilometrePerHour: return "km/h"
        case .milePerHour: return "mph"
        case .knot: return "knot"
        case .footPerSecond: return "ft/s"
        }
    }
}
