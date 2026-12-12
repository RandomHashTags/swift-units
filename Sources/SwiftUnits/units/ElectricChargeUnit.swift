
public struct ElectricChargeUnit: Unit {
    public typealias TargetUnitType = ElectricChargeUnitType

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

        case .coulomb:
            switch unit {
            case .coulomb: return value
            }

        }
    }
}