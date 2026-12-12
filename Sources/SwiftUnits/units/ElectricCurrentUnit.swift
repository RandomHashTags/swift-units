
public struct ElectricCurrentUnit: Unit {
    public typealias TargetUnitType = ElectricCurrentUnitType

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

        case .ampere:
            switch unit {
            case .ampere: return value
            }

        }
    }

    /// Converts this ``ElectricCurrentUnit`` to an ``ElectricChargeUnit``. Default is the coulomb.
    public func toElectricCharge() -> ElectricChargeUnit {
        let value = convertValue(to: .normal, .ampere)
        return .init(type: .coulomb, value: value)
    }
}