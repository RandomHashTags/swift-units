
public struct IlluminanceUnit: Unit {
    public typealias TargetUnitType = IlluminanceUnitType

    public var value:ValuePrecisionType
    public var prefix:MetricPrefix
    public var type:TargetUnitType

    public init(
        prefix: MetricPrefix,
        type: TargetUnitType,
        value: ValuePrecisionType
    ) {
        self.prefix = prefix
        self.type = type
        self.value = value
    }

    public func convertValue(to unit: TargetUnitType) -> ValuePrecisionType {
        switch type {

        case .lux:
            switch unit {
            case .lux: return value
            case .phot: return value.move_decimal(-4)
            case .footCandle: return value * ValuePrecisionType("0.092903040000084")!
            }

        case .phot:
            switch unit {
            case .lux: return value.move_decimal(4)
            case .phot: return value
            case .footCandle: return value * ValuePrecisionType("929")!
            }

        case .footCandle:
            switch unit {
            case .lux: return value * ValuePrecisionType("10.76391041669999")!
            case .phot: return value * ValuePrecisionType("0.001076")!
            case .footCandle: return value
            }

        }
    }
}