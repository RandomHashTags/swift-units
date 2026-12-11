
public struct AreaUnit: Unit {
    public typealias TargetUnitType = AreaUnitType

    public var value:FloatType
    public var prefix:MetricPrefix
    public var type:TargetUnitType

    public init(
        prefix: MetricPrefix,
        type: TargetUnitType,
        value: FloatType
    ) {
        self.prefix = prefix
        self.type = type
        self.value = value
    }

    public func convertValue(to unit: TargetUnitType) -> FloatType {
        switch type {

        case .squareMetre:
            switch unit {
            case .squareMetre: return value

            case .squareMile: return value / FloatType("2589988.110336")!
            case .squareYard: return value / FloatType("0.83612736")!
            case .squareFoot: return value / FloatType("0.09290304")!
            case .squareInch: return value * FloatType("1550.0031000062")!
            }

        case .squareMile:
            switch unit {
            case .squareMetre: return value * FloatType("2589988.110336")!

            case .squareMile: return value
            case .squareYard: return value * FloatType("3097600")!
            case .squareFoot: return value * FloatType("27878400")!
            case .squareInch: return value * FloatType("4014489600")!
            }

        case .squareYard:
            switch unit {
            case .squareMetre: return value * FloatType("0.83612736")!

            case .squareMile: return value / FloatType("3097600")!
            case .squareYard: return value
            case .squareFoot: return value * FloatType("9")!
            case .squareInch: return value * FloatType("1296")!
            }

        case .squareFoot:
            switch unit {
            case .squareMetre: return value * FloatType("0.09290304")!

            case .squareMile: return value / FloatType("27878400")!
            case .squareYard: return value / FloatType("9")!
            case .squareFoot: return value
            case .squareInch: return value * FloatType("144")!
            }

        case .squareInch:
            switch unit {
            case .squareMetre: return value / FloatType("1550.0031000062")!

            case .squareMile: return value / FloatType("4014489600")!
            case .squareYard: return value / FloatType("1296")!
            case .squareFoot: return value / FloatType("144")!
            case .squareInch: return value
            }
        }
    }
}