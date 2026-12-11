
public struct FrequencyUnit: Unit {
    public typealias TargetUnitType = FrequencyUnitType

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

        case .wavelength:
            switch unit {
            case .wavelength: return value
            case .hertz: return value / FloatType("299792458")!
            }

        case .hertz:
            switch unit {
            case .wavelength: return value * FloatType("299792458")!
            case .hertz: return value
            }

        }
    }
}