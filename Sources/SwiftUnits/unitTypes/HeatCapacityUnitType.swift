
public enum HeatCapacityUnitType: UnitType {
    public static let category = UnitCategory.heatCapacity
    
    case joulePerKelvin
    //case kilogram_meter_squared_per_second_squared_per_kelvin
    
    public var siUnitSymbol: String {
        switch self {
        case .joulePerKelvin: return "J/K"
        //case .kilogram_meter_squared_per_second_squared_per_kelvin: return "kg⋅m" + 2.as_superscript + "⋅s" + -2.as_superscript + "⋅K" + -1.as_superscript
        }
    }
}
