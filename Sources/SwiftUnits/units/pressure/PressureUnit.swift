
/*
public struct PressureUnit: Unit {
    public typealias TargetUnitType = PressureUnitType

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

        case .pascal:
            switch unit {
            case .pascal: return value
            case .poundPerSquareInch: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1290320000", divisor: "8896443230521"))
            case .standardAtmosphere: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "101325"))
            }

        case .poundPerSquareInch:
            switch unit {
            case .pascal: return value * ValuePrecisionType(integer: HugeInt("6894"), remainder: HugeRemainder(dividend: "977150521", divisor: "1290320000"))
            case .poundPerSquareInch: return value
            case .standardAtmosphere: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1270920461503", divisor: "18677382000000"))
            }

        case .standardAtmosphere:
            switch unit {
            case .pascal: return value * ValuePrecisionType("101325")
            case .poundPerSquareInch: return value * ValuePrecisionType(integer: HugeInt("14"), remainder: HugeRemainder(dividend: "884495538958", divisor: "1270920461503"))
            case .standardAtmosphere: return value
            }
        }
    }
}*/