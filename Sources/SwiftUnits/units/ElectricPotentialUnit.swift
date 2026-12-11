
public struct ElectricPotentialUnit: Unit {
    public typealias TargetUnitType = ElectricPotentialUnitType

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

        case .abvolt:
            switch unit {
            case .abvolt: return value
            case .volt: return value.move_decimal(-8)
            case .statvolt: return value * FloatType("0.000000000033356409519815")!
            }
        case .volt:
            switch unit {
            case .abvolt: return value.move_decimal(8)
            case .volt: return value
            case .statvolt: return value * FloatType("0.0033356409519815")!
            }

        case .statvolt:
            switch unit {
            case .abvolt: return value * FloatType("29979245800")! // TODO: fix (not exact conversion)
            case .volt: return value * FloatType("299.792458")!
            case .statvolt: return value
            }

        }
    }
}