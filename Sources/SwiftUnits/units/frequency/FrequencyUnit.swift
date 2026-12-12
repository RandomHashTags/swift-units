
public struct FrequencyUnit: Unit {
    public typealias TargetUnitType = FrequencyUnitType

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

        case .wavelength:
            switch unit {
            case .wavelength: return value
            case .hertz: return value / ValuePrecisionType("299792458")!
            }

        case .hertz:
            switch unit {
            case .wavelength: return value * ValuePrecisionType("299792458")!
            case .hertz: return value
            }

        }
    }
}