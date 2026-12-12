
public struct ElectricPotentialUnit: Unit {
    public typealias TargetUnitType = ElectricPotentialUnitType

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

        case .abvolt:
            switch unit {
            case .abvolt: return value
            case .volt: return value.move_decimal(-8)
            case .statvolt: return value * ValuePrecisionType("0.000000000033356409519815")!
            }
        case .volt:
            switch unit {
            case .abvolt: return value.move_decimal(8)
            case .volt: return value
            case .statvolt: return value * ValuePrecisionType("0.0033356409519815")!
            }

        case .statvolt:
            switch unit {
            case .abvolt: return value * ValuePrecisionType("29979245800")! // TODO: fix (not exact conversion)
            case .volt: return value * ValuePrecisionType("299.792458")!
            case .statvolt: return value
            }

        }
    }
}