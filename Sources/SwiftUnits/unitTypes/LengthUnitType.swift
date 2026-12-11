
public enum LengthUnitType: UnitType {
    public static let category = UnitCategory.length
    
    case angstrom
    
    case inch
    case foot
    case yard
    case furlong
    case mile
    case nauticalMile
    
    case metre
    
    
    public var siUnitSymbol: String {
        switch self {
        case .angstrom: return "Å"
        case .metre: return "m"
            
        case .nauticalMile: return "nmi"
        case .mile: return "mi"
        case .furlong: return "fur"
        case .yard: return "yd"
        case .foot: return "′"
        case .inch: return "″"
        }
    }
}
