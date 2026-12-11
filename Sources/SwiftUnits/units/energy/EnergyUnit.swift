
public struct EnergyUnit: Unit {
    public typealias TargetUnitType = EnergyUnitType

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

        case .joule:
            switch unit {
            case .joule: return value
            case .electronvolt: return value * FloatType("6241509343260179456")!
            }

        case .electronvolt:
            switch unit {
            case .joule: return value / FloatType("6241509343260179456")!
            case .electronvolt: return value
            }
        }
    }

    /*
    /// Converts this ``EnergyUnit`` to a ``MassUnit``. Default is the kilogram.
    public func toMass(
        unitPrefix: MetricPrefix = .kilo,
        unitType: MassUnitType = .gram
    ) -> MassUnit {
        let kilograms = convertValue(to: .joule) / MathematicalConstant.speedOfLightInAVacuum().value
        let kilogramsMass = MassUnit(prefix: .kilo, type: .gram, value: kilograms)
        return kilogramsMass.convertTo(prefix: unitPrefix, unit: unitType)
    }*/
}