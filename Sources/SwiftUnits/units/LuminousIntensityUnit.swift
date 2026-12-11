
public struct LuminousIntensityUnit: Unit {
    public typealias TargetUnitType = LuminousIntensityUnitType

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

        case .candela:
            switch unit {
            case .candela: return value
            }

        }
    }
}