
/*
public struct MassUnit: Unit {
    public typealias TargetUnitType = MassUnitType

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

        case .dalton:
            switch unit {
            case .dalton: return value
            case .gram: return value * ValuePrecisionType("0.00000000000000000000000166053906660")!
            case .ounce: return value * ValuePrecisionType("0.00000000000000000000000005857347208778973")!
            case .pound: return value * ValuePrecisionType("0.000000000000000000000000003660842002258548")!
            case .tonne: return value * ValuePrecisionType("0.0000000000000000000000000000016605300000000003")!
            }

        case .gram:
            switch unit {
            case .dalton: return value * ValuePrecisionType("602217364335483200000000")!
            case .gram: return value
            case .ounce: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "1600000", divisor: "45359237"))
            case .pound: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "100000", divisor: "45359237"))
            case .tonne: return value.move_decimal(-6)
            }

        case .ounce:
            switch unit {
            case .dalton: return value * ValuePrecisionType("17072575081449896000000000")
            case .gram: return value * ValuePrecisionType(integer: "28", remainder: HugeRemainder(dividend: "559237", divisor: "1600000"))
            case .ounce: return value
            case .pound: return value * ValuePrecisionType("0.0625")
            case .tonne: return value * ValuePrecisionType(integer: HugeInt.zero, remainder: HugeRemainder(dividend: "45359237", divisor: "1600000000000"))
            }

        case .pound:
            switch unit {
            case .dalton: return value * ValuePrecisionType("273161201544085320000000000")!
            case .gram: return value * ValuePrecisionType("453.59237")!
            case .ounce: return value * ValuePrecisionType("16")!
            case .pound: return value
            case .tonne: return value * ValuePrecisionType("0.00045359237")!
            }

        case .tonne:
            switch unit {
            case .dalton: return value * ValuePrecisionType("602217364335483200000000000000")
            case .gram: return value.move_decimal(6)
            case .ounce: return value * ValuePrecisionType(integer: HugeInt("35273"), remainder: HugeRemainder(dividend: "43633299", divisor: "45359237"))
            case .pound: return value * ValuePrecisionType(integer: HugeInt("2204"), remainder: HugeRemainder(dividend: "28241652", divisor: "45359237"))
            case .tonne: return value
            }
        }
    }

    /// Converts this ``MassUnit`` to a ``EnergyUnit``. Default is the joule.
    public func toEnergy(
        unitPrefix: MetricPrefix = .normal,
        unitType: EnergyUnitType = .joule
    ) -> EnergyUnit {
        let kilograms = convertValue(to: .kilo, .gram)
        let joules = kilograms * MathematicalConstant.speedOfLightInAVacuumSquared().value
        let joulesEnergy = EnergyUnit(type: .joule, value: joules)
        return joulesEnergy.convertTo(prefix: unitPrefix, unit: unitType)
    }
}*/