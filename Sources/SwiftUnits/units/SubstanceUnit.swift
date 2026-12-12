
public struct SubstanceUnit: Unit {
    public typealias TargetUnitType = SubstanceUnitType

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
        case .elementaryEntities:
            switch unit {
            case .elementaryEntities: return value
            case .mole: return value / ValuePrecisionType("602214076000000000000000")!
            }

        case .mole:
            switch unit {
            case .elementaryEntities: return value * ValuePrecisionType("602214076000000000000000")!
            case .mole: return value
            }
        }
    }
}