
public enum AreaUnitType: UnitType {
    public static let category = UnitCategory.area
    
    case squareMetre
    
    case squareMile
    case squareYard
    case squareFoot
    case squareInch
    
    public var siUnitSymbol: String {
        switch self {
        case .squareMetre: return "m" + 2.asSuperscript
        case .squareMile: return "mi" + 2.asSuperscript
        case .squareYard: return "yd" + 2.asSuperscript
        case .squareFoot: return "ft" + 2.asSuperscript
        case .squareInch: return "in" + 2.asSuperscript
        }
    }
}
