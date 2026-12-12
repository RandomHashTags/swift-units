
/// AKA: Magnetic Flux Density Unit
public struct MagneticInductionUnit: Unit {
    public typealias TargetUnitType = MagneticInductionUnitType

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
        case .gauss:
            switch unit {
            case .gauss: return value
            case .tesla: return value.move_decimal(-4)
            }

        case .tesla:
            switch unit {
            case .gauss: return value.move_decimal(4)
            case .tesla: return value
            }
        }
    }
}