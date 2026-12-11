
public enum AccelerationUnitType: UnitType {
    public static let category = UnitCategory.acceleration
    
    case metresPerSecondPerSecond
    
    public var siUnitSymbol: String {
        switch self {
        case .metresPerSecondPerSecond: return "m/s2"
        }
    }
}
