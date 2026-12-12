
/*
public struct TimeUnit: Unit {
    public typealias TargetUnitType = TimeUnitType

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

        case .second:
            switch unit {
            case .second: return value
            case .minute: return value / ValuePrecisionType("60")!
            case .hour: return value / ValuePrecisionType("3600")!
            case .day: return value / ValuePrecisionType("86400")!
            case .week: return value / ValuePrecisionType("604800")!
            case .month: return value / ValuePrecisionType("2592000")!
            case .year: return value / ValuePrecisionType("31557600")!
            case .decade: return value / ValuePrecisionType("315576000")!
            case .century: return value / ValuePrecisionType("3155760000")!
            case .millennium: return value / ValuePrecisionType("31557600000")!
            }

        case .minute:
            switch unit {
            case .second: return value * ValuePrecisionType("60")!
            case .minute: return value
            case .hour: return value / ValuePrecisionType("60")!
            case .day: return value / ValuePrecisionType("1440")!
            case .week: return value / ValuePrecisionType("10080")!
            case .month: return value / ValuePrecisionType("43200")!
            case .year: return value / ValuePrecisionType("525960")!
            case .decade: return value / ValuePrecisionType("5259600")!
            case .century: return value / ValuePrecisionType("52596000")!
            case .millennium: return value / ValuePrecisionType("525960000") !
            }

        case .hour:
            switch unit {
            case .second: return value * ValuePrecisionType("3600")!
            case .minute: return value * ValuePrecisionType("60")!
            case .hour: return value
            case .day: return value / ValuePrecisionType("24")!
            case .week: return value / ValuePrecisionType("168")!
            case .month: return value / ValuePrecisionType("720")!
            case .year: return value / ValuePrecisionType("8766")!
            case .decade: return value / ValuePrecisionType("87660")!
            case .century: return value / ValuePrecisionType("876600")!
            case .millennium: return value / ValuePrecisionType("8766000")!
            }

        case .day:
            switch unit {
            case .second: return value * ValuePrecisionType("86400")!
            case .minute: return value * ValuePrecisionType("1440")!
            case .hour: return value * ValuePrecisionType("24")!
            case .day: return value
            case .week: return value / ValuePrecisionType("7")!
            case .month: return value / ValuePrecisionType("30")!
            case .year: return value / ValuePrecisionType(integer: HugeInt("365"), remainder: HugeRemainder(dividend: "1", divisor: "4"))
            case .decade: return value / ValuePrecisionType(integer: HugeInt("3652"), remainder: HugeRemainder(dividend: "1", divisor: "2"))
            case .century: return value / ValuePrecisionType("36525")!
            case .millennium: return value / ValuePrecisionType("365250")!
            }

        case .week:
            switch unit {
            case .second: return value * ValuePrecisionType("604800")!
            case .minute: return value * ValuePrecisionType("10080")!
            case .hour: return value * ValuePrecisionType("168")!
            case .day: return value * ValuePrecisionType("7")!
            case .week: return value
            case .month: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "7", divisor: "30"))
            case .year: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "28", divisor: "1461"))
            case .decade: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "14", divisor: "7305"))
            case .century: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "7", divisor: "36525"))
            case .millennium: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "7", divisor: "365250"))
            }

        case .month:
            switch unit {
            case .second: return value * ValuePrecisionType("414720")!
            case .minute: return value * ValuePrecisionType("17280")!
            case .hour: return value * ValuePrecisionType("720")!
            case .day: return value * ValuePrecisionType("30")!
            case .week: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "30", divisor: "7"))
            case .month: return value
            case .year: return value / ValuePrecisionType("12")! // TODO: fix
            case .decade: return value / ValuePrecisionType("120")! // TODO: fix
            case .century: return value / ValuePrecisionType("1200")! // TODO: fix
            case .millennium: return value / ValuePrecisionType("12000")! // TODO: fix
            }

        case .year:
            switch unit {
            case .second: return value * ValuePrecisionType("31557600")!
            case .minute: return value * ValuePrecisionType("525960")!
            case .hour: return value * ValuePrecisionType("8766")!
            case .day: return value * ValuePrecisionType(integer: HugeInt("365"), remainder: HugeRemainder(dividend: "1", divisor: "4"))
            case .week: return value * ValuePrecisionType(integer: HugeInt("52"), remainder: HugeRemainder(dividend: "1", divisor: "8")) // TODO: fix
            case .month: return value * ValuePrecisionType("12")!
            case .year: return value
            case .decade: return value.move_decimal(-1)
            case .century: return value.move_decimal(-2)
            case .millennium: return value.move_decimal(-3)
            }

        case .decade:
            switch unit {
            case .second: return value * ValuePrecisionType("315576000")!
            case .minute: return value * ValuePrecisionType("5259600")!
            case .hour: return value * ValuePrecisionType("87660")!
            case .day: return value * ValuePrecisionType(integer: "3652", remainder: HugeRemainder(dividend: "1", divisor: "2"))
            case .week: return value * ValuePrecisionType("520")! // TODO: fix
            case .month: return value * ValuePrecisionType("120")! // TODO: fix
            case .year: return value.move_decimal(1)
            case .decade: return value
            case .century: return value.move_decimal(-1)
            case .millennium: return value.move_decimal(-2)
            }

        case .century:
            switch unit {
            case .second: return value * ValuePrecisionType("3155760000")!
            case .minute: return value * ValuePrecisionType("52596000")!
            case .hour: return value * ValuePrecisionType("876600")!
            case .day: return value * ValuePrecisionType("36525")!
            case .week: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "36525", divisor: "7"))
            case .month: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "36525", divisor: "30"))
            case .year: return value.move_decimal(2)
            case .decade: return value.move_decimal(1)
            case .century: return value
            case .millennium: return value.move_decimal(-1)
            }

        case .millennium:
            switch unit {
            case .second: return value * ValuePrecisionType("31557600000")!
            case .minute: return value * ValuePrecisionType("525960000")!
            case .hour: return value * ValuePrecisionType("8766000")!
            case .day: return value * ValuePrecisionType("365250")!
            case .week: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "365250", divisor: "7"))
            case .month: return value * ValuePrecisionType("12175")!
            case .year: return value.move_decimal(3)
            case .decade: return value.move_decimal(2)
            case .century: return value.move_decimal(1)
            case .millennium: return value
            }
        }
    }
}*/