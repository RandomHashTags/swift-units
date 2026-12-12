
/*
public struct TemperatureUnit: Unit {
    public typealias TargetUnitType = TemperatureUnitType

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

        case .reaumur:
            switch unit {
            case .reaumur: return value
            case .celsius: return value * ValuePrecisionType("1.25")
            case .fahrenheit: return (value * ValuePrecisionType("2.25")) + ValuePrecisionType("32")
            case .kelvin: return (value * ValuePrecisionType("1.25")) + ValuePrecisionType("273.15")
            case .rankine: return (value * ValuePrecisionType("2.25")) + ValuePrecisionType("491.67")
            }

        case .celsius:
            switch unit {
            case .reaumur: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "4", divisor: "5"))
            case .celsius: return value
            case .fahrenheit: return (value * ValuePrecisionType(integer: HugeInt("1"), remainder: HugeRemainder(dividend: "4", divisor: "5"))) + ValuePrecisionType("32")
            case .kelvin: return value + ValuePrecisionType(integer: HugeInt("273"), remainder: HugeRemainder(dividend: "15", divisor: "100"))
            case .rankine: return (value + ValuePrecisionType(integer: HugeInt("273"), remainder: HugeRemainder(dividend: "15", divisor: "100"))) * ValuePrecisionType(integer: HugeInt("1"), remainder: HugeRemainder(dividend: "4", divisor: "5"))
            }

        case .fahrenheit:
            switch unit {
            case .reaumur: return (value - ValuePrecisionType("32")) * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "4", divisor: "9"))
            case .celsius: return (value - ValuePrecisionType("32")) * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "9"))
            case .fahrenheit: return value
            case .kelvin: return (value + ValuePrecisionType(integer: HugeInt("459"), remainder: HugeRemainder(dividend: "67", divisor: "100"))) * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "9"))
            case .rankine: return value + ValuePrecisionType(integer: HugeInt("459"), remainder: HugeRemainder(dividend: "67", divisor: "100"))
            }

        case .kelvin:
            switch unit {
            case .reaumur: return (value - ValuePrecisionType("273.15")) * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "4", divisor: "5"))
            case .celsius: return value - ValuePrecisionType(integer: HugeInt("273"), remainder: HugeRemainder(dividend: "15", divisor: "100"))
            case .fahrenheit: return (ValuePrecisionType(integer: HugeInt("1"), remainder: HugeRemainder(dividend: "8", divisor: "10")) * value) - ValuePrecisionType(integer: HugeInt("459"), remainder: HugeRemainder(dividend: "67", divisor: "100"))
            case .kelvin: return value
            case .rankine: return ValuePrecisionType(integer: HugeInt("1"), remainder: HugeRemainder(dividend: "8", divisor: "10")) * value
            }

        case .rankine:
            switch unit {
            case .reaumur: return (value - ValuePrecisionType("491.67")) * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "4", divisor: "9"))
            case .celsius: return (value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "9"))) - ValuePrecisionType(integer: HugeInt("273"), remainder: HugeRemainder(dividend: "15", divisor: "100"))
            case .fahrenheit: return value - ValuePrecisionType(integer: HugeInt("459"), remainder: HugeRemainder(dividend: "67", divisor: "100"))
            case .kelvin: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "9"))
            case .rankine: return value
            }
        }
    }
}*/