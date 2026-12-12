
public struct LuminousFluxUnit: Unit {
    public typealias TargetUnitType = LuminousFluxUnitType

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

        case .lumen:
            switch unit {
            case .lumen: return value
            }

        }
    }
}