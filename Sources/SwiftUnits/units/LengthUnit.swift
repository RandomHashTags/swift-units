/*
public struct LengthUnit: Unit {
    public typealias TargetUnitType = LengthUnitType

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

        case .angstrom:
            switch unit {
            case .angstrom: return value
            case .inch: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "254000000"))
            case .foot: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "3048000000"))
            case .yard: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "9144000000"))
            case .furlong: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "2011680000000"))
            case .mile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "16093440000000"))
            case .nauticalMile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "30078256336128"))
            case .metre: return value.move_decimal(-10)
            }

        case .metre:
            switch unit {
            case .angstrom: return value.move_decimal(10)
            case .inch: return value * ValuePrecisionType(integer: HugeInt("39"), remainder: HugeRemainder(dividend: "47", divisor: "127"))
            case .foot: return value * ValuePrecisionType(integer: HugeInt("3"), remainder: HugeRemainder(dividend: "107", divisor: "381"))
            case .yard: return value * ValuePrecisionType(integer: HugeInt.one, remainder: HugeRemainder(dividend: "107", divisor: "1143"))
            case .furlong: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "125", divisor: "25146"))
            case .mile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "125", divisor: "201168"))
            case .nauticalMile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "1852"))
            case .metre: return value
            }

        case .nauticalMile:
            switch unit {
            case .angstrom: return value * ValuePrecisionType("18520000000000")
            case .inch: return value * ValuePrecisionType(integer: HugeInt("72913"), remainder: HugeRemainder(dividend: "49", divisor: "127"))
            case .foot: return value * ValuePrecisionType(integer: HugeInt("6076"), remainder: HugeRemainder(dividend: "44", divisor: "381"))
            case .yard: return value * ValuePrecisionType(integer: HugeInt("2025"), remainder: HugeRemainder(dividend: "425", divisor: "1143"))
            case .furlong: return value * ValuePrecisionType(integer: HugeInt("9"), remainder: HugeRemainder(dividend: "2593", divisor: "12573"))
            case .mile: return value * ValuePrecisionType(integer: HugeInt.one, remainder: HugeRemainder(dividend: "7583", divisor: "50292"))
            case .nauticalMile: return value
            case .metre: return value * ValuePrecisionType("1852")
            }

        case .mile:
            switch unit {
            case .angstrom: return value * ValuePrecisionType("16093440000000")
            case .inch: return value * ValuePrecisionType("63360")
            case .foot: return value * ValuePrecisionType("5280")
            case .yard: return value * ValuePrecisionType("1760")
            case .furlong: return value * ValuePrecisionType("8")
            case .mile: return value
            case .nauticalMile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "50292", divisor: "57875"))
            case .metre: return value * ValuePrecisionType("1609.344")
            }

        case .furlong:
            switch unit {
            case .angstrom: return value * ValuePrecisionType("3048000000")
            case .inch: return value * ValuePrecisionType("7920")
            case .foot: return value * ValuePrecisionType("660")
            case .yard: return value * ValuePrecisionType("220")
            case .furlong: return value
            case .mile: return value * ValuePrecisionType("0.125")
            case .nauticalMile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "12573", divisor: "115750"))
            case .metre: return value * ValuePrecisionType("201.168")
            }

        case .yard:
            switch unit {
            case .angstrom: return value * ValuePrecisionType("9144000000")
            case .inch: return value * ValuePrecisionType("36")
            case .foot: return value * ValuePrecisionType("3")
            case .yard: return value
            case .furlong: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "220"))
            case .mile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "1760"))
            case .nauticalMile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1143", divisor: "2315000"))
            case .metre: return value * ValuePrecisionType("0.9144")
            }

        case .foot:
            switch unit {
            case .angstrom: return value * ValuePrecisionType("3048000000")
            case .inch: return value * ValuePrecisionType("12")
            case .foot: return value
            case .yard: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "3"))
            case .furlong: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "660"))
            case .mile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "5280"))
            case .nauticalMile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "381", divisor: "2315000"))
            case .metre: return value * ValuePrecisionType("0.3048")
            }

        case .inch:
            switch unit {
            case .angstrom: return value * ValuePrecisionType("254000000")
            case .inch: return value
            case .foot: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "12"))
            case .yard: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "36"))
            case .furlong: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "7920"))
            case .mile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1", divisor: "63360"))
            case .nauticalMile: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "127", divisor: "9260000"))
            case .metre: return value * ValuePrecisionType("0.0254")
            }
        }
    }
}*/