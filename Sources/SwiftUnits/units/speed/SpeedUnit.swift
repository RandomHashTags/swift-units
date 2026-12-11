
/*
public struct SpeedUnit: Unit {
    public typealias TargetUnitType = SpeedUnitType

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

        case .metrePerSecond:
            switch unit {
            case .metrePerSecond: return value
            case .kilometrePerHour: return value * FloatType("3.6")
            case .milePerHour: return value * FloatType(integer: HugeInt("2"), remainder: HugeRemainder(dividend: "331", divisor: "1397"))
            case .knot: return value * FloatType(integer: HugeInt.one, remainder: HugeRemainder(dividend: "437", divisor: "463"))
            case .footPerSecond: return value * FloatType(integer: HugeInt("3"), remainder: HugeRemainder(dividend: "107", divisor: "381"))
            }

        case .kilometrePerHour:
            switch unit {
            case .metrePerSecond: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "5", divisor: "18"))
            case .kilometrePerHour: return value
            case .milePerHour: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "15625", divisor: "25146"))
            case .knot: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "250", divisor: "463"))
            case .footPerSecond: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "3125", divisor: "3429"))
            }

        case .milePerHour:
            switch unit {
            case .metrePerSecond: return value * FloatType("0.44704")
            case .kilometrePerHour: return value * FloatType("1.609344")
            case .milePerHour: return value
            case .knot: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "50292", divisor: "57875"))
            case .footPerSecond: return value * FloatType(integer: HugeInt.one, remainder: HugeRemainder(dividend: "7", divisor: "15"))
            }

        case .knot:
            switch unit {
            case .metrePerSecond: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "463", divisor: "900"))
            case .kilometrePerHour: return value * FloatType("1.852")
            case .milePerHour: return value * FloatType(integer: HugeInt.one, remainder: HugeRemainder(dividend: "7583", divisor: "50292"))
            case .knot: return value
            case .footPerSecond: return value * FloatType(integer: HugeInt.one, remainder: HugeRemainder(dividend: "4717", divisor: "6858"))
            }

        case .footPerSecond:
            switch unit {
            case .metrePerSecond: return value * FloatType("0.3048")
            case .kilometrePerHour: return value * FloatType("1.09728")
            case .milePerHour: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "15", divisor: "22"))
            case .knot: return value * FloatType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "6858", divisor: "11575"))
            case .footPerSecond: return value
            }
        }
    }
}*/