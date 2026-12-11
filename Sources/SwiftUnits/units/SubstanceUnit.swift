
public struct SubstanceUnit: Unit {
    public typealias TargetUnitType = SubstanceUnitType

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
        case .elementaryEntities:
            switch unit {
            case .elementaryEntities: return value
            case .mole: return value / FloatType("602214076000000000000000")!
            }

        case .mole:
            switch unit {
            case .elementaryEntities: return value * FloatType("602214076000000000000000")!
            case .mole: return value
            }
        }
    }
}