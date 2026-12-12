
public struct ElectricPowerUnit: Unit {
    public typealias TargetUnitType = ElectricPowerUnitType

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

        case .watt:
            switch unit {
            case .watt: return value
            }

        }
    }

    /// Converts this ``ElectricPowerUnit`` to an ``ActionUnit``. Default is the joule-second.
    public func toAction() -> ActionUnit {
        let value = convertValue(to: .normal, .watt)
        return .init(type: .jouleSecond, value: value)
    }
}