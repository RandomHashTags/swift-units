
/*
public struct TemperatureUnit: Unit {
    public typealias TargetUnitType = TemperatureUnitType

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

        case .reaumur:
            switch unit {
            case .reaumur: return value
            case .celsius: return value * FloatType("1.25")
            case .fahrenheit: return (value * FloatType("2.25")) + FloatType("32")
            case .kelvin: return (value * FloatType("1.25")) + FloatType("273.15")
            case .rankine: return (value * FloatType("2.25")) + FloatType("491.67")
            }

        case .celsius:
            switch unit {
            case .reaumur: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "4", divisor: "5"))
            case .celsius: return value
            case .fahrenheit: return (value * FloatType(integer: HugeInt("1"), remainder: HugeRemainder(dividend: "4", divisor: "5"))) + FloatType("32")
            case .kelvin: return value + FloatType(integer: HugeInt("273"), remainder: HugeRemainder(dividend: "15", divisor: "100"))
            case .rankine: return (value + FloatType(integer: HugeInt("273"), remainder: HugeRemainder(dividend: "15", divisor: "100"))) * FloatType(integer: HugeInt("1"), remainder: HugeRemainder(dividend: "4", divisor: "5"))
            }

        case .fahrenheit:
            switch unit {
            case .reaumur: return (value - FloatType("32")) * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "4", divisor: "9"))
            case .celsius: return (value - FloatType("32")) * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "9"))
            case .fahrenheit: return value
            case .kelvin: return (value + FloatType(integer: HugeInt("459"), remainder: HugeRemainder(dividend: "67", divisor: "100"))) * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "9"))
            case .rankine: return value + FloatType(integer: HugeInt("459"), remainder: HugeRemainder(dividend: "67", divisor: "100"))
            }

        case .kelvin:
            switch unit {
            case .reaumur: return (value - FloatType("273.15")) * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "4", divisor: "5"))
            case .celsius: return value - FloatType(integer: HugeInt("273"), remainder: HugeRemainder(dividend: "15", divisor: "100"))
            case .fahrenheit: return (FloatType(integer: HugeInt("1"), remainder: HugeRemainder(dividend: "8", divisor: "10")) * value) - FloatType(integer: HugeInt("459"), remainder: HugeRemainder(dividend: "67", divisor: "100"))
            case .kelvin: return value
            case .rankine: return FloatType(integer: HugeInt("1"), remainder: HugeRemainder(dividend: "8", divisor: "10")) * value
            }

        case .rankine:
            switch unit {
            case .reaumur: return (value - FloatType("491.67")) * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "4", divisor: "9"))
            case .celsius: return (value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "9"))) - FloatType(integer: HugeInt("273"), remainder: HugeRemainder(dividend: "15", divisor: "100"))
            case .fahrenheit: return value - FloatType(integer: HugeInt("459"), remainder: HugeRemainder(dividend: "67", divisor: "100"))
            case .kelvin: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "9"))
            case .rankine: return value
            }
        }
    }
}*/