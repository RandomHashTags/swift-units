
public struct DensityUnit: Unit {
    public typealias TargetUnitType = DensityUnitType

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

        case .kilogramPerCubicMetre:
            switch unit {
            case .kilogramPerCubicMetre: return value
            case .gramPerCubicCentimetre: return value.move_decimal(-3)
            }

        case .gramPerCubicCentimetre:
            switch unit {
            case .kilogramPerCubicMetre: return value.move_decimal(3)
            case .gramPerCubicCentimetre: return value
            }

        }
    }
}