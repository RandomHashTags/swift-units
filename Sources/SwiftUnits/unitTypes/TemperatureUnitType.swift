
public enum TemperatureUnitType: UnitType {
    public static let category = UnitCategory.temperature
    
    case reaumur
    case fahrenheit
    case celsius
    case kelvin
    case rankine
    
    public var siUnitSymbol: String {
        switch self {
        case .reaumur: return "Ré"
        case .celsius: return "C"
        case .fahrenheit: return "F"
        case .kelvin: return "K"
        case .rankine: return "R"
        }
    }
    
    public func absoluteZero<F: UnitValuePrecisionProtocol>() -> F {
        switch self {
        case .reaumur: return F("-218.52")!
        case .celsius: return F("-273.15")!
        case .fahrenheit: return F("-459.67")!
        case .kelvin: return F.zero
        case .rankine: return F.zero
        }
    }
}
