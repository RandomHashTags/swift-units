
public struct HeatCapacityUnit: Unit {
    public typealias TargetUnitType = HeatCapacityUnitType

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

        case .joulePerKelvin:
            switch unit {
            case .joulePerKelvin: return value
            }

        }
    }
}