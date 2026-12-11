
public enum FrequencyUnitType: UnitType {
    public static let category = UnitCategory.frequency

    /// Measured in metres.
    case wavelength
    
    case hertz
        
    public var siUnitSymbol: String {
        switch self {
        case .wavelength: return "m"
            
        case .hertz: return "Hz"
        }
    }
}
