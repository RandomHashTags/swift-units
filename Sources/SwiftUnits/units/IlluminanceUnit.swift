
public struct IlluminanceUnit: Unit {
    public typealias TargetUnitType = IlluminanceUnitType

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

        case .lux:
            switch unit {
            case .lux: return value
            case .phot: return value.move_decimal(-4)
            case .footCandle: return value * FloatType("0.092903040000084")!
            }

        case .phot:
            switch unit {
            case .lux: return value.move_decimal(4)
            case .phot: return value
            case .footCandle: return value * FloatType("929")!
            }

        case .footCandle:
            switch unit {
            case .lux: return value * FloatType("10.76391041669999")!
            case .phot: return value * FloatType("0.001076")!
            case .footCandle: return value
            }

        }
    }
}