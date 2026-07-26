
// MARK: Convenience conversions
public extension ExpressibleByIntegerLiteral {
    func to_unit<T: Unit>(prefix: MetricPrefix = .normal, unit: T.TargetUnitType) -> T {
        return T.init(prefix: prefix, type: unit, value: "\(self)")
    }
}
public extension ExpressibleByFloatLiteral {
    func to_unit<T: Unit>(prefix: MetricPrefix = .normal, unit: T.TargetUnitType) -> T {
        return T.init(prefix: prefix, type: unit, value: "\(self)")
    }
}

// MARK: ExpressibleByIntegerLiteral
public extension ExpressibleByIntegerLiteral {
    // MARK: AccelerationUnit
    func metres_per_second_squared() -> AccelerationUnit {
        return to_unit(unit: .metresPerSecondPerSecond)
    }
    
    // MARK: ActionUnit
    func joule_seconds() -> ActionUnit {
        return to_unit(unit: .jouleSecond)
    }
    
    // MARK: DensityUnit
    func kilograms_per_cubic_metre() -> DensityUnit {
        return to_unit(unit: .kilogramPerCubicMetre)
    }
    func grams_per_cubmic_centimetre() -> DensityUnit {
        return to_unit(unit: .gramPerCubicCentimetre)
    }
    
    // MARK: ElectricChargeUnit
    func coulombs() -> ElectricChargeUnit {
        return to_unit(unit: .coulomb)
    }
    
    // MARK: ForceUnit
    func newtons() -> ForceUnit {
        return to_unit(unit: .newton)
    }
}

// MARK: ExpressibleByFloatLiteral
public extension ExpressibleByFloatLiteral {
    // MARK: AccelerationUnit
    func metres_per_second_squared() -> AccelerationUnit {
        return to_unit(unit: .metresPerSecondPerSecond)
    }
    
    // MARK: ActionUnit
    func joule_seconds() -> ActionUnit {
        return to_unit(unit: .jouleSecond)
    }
    
    // MARK: DensityUnit
    func kilograms_per_cubic_metre() -> DensityUnit {
        return to_unit(unit: .kilogramPerCubicMetre)
    }
    func grams_per_cubmic_centimetre() -> DensityUnit {
        return to_unit(unit: .gramPerCubicCentimetre)
    }
    
    // MARK: ElectricChargeUnit
    func coulombs() -> ElectricChargeUnit {
        return to_unit(unit: .coulomb)
    }
    
    // MARK: EnergyUnit
    func electronvolts() -> EnergyUnit {
        return to_unit(unit: .electronvolt)
    }
    func joules() -> EnergyUnit {
        return to_unit(unit: .joule)
    }
    func kilojoules() -> EnergyUnit {
        return to_unit(prefix: .kilo, unit: .joule)
    }
    
    // MARK: ForceUnit
    func newtons() -> ForceUnit {
        return to_unit(unit: ForceUnitType.newton)
    }
    
    // MARK: FrequencyUnit
    func wavelength() -> FrequencyUnit {
        return to_unit(unit: .wavelength)
    }
    func hertz() -> FrequencyUnit {
        return to_unit(unit: .hertz)
    }
    func megahertz() -> FrequencyUnit {
        return to_unit(prefix: .mega, unit: .hertz)
    }
    func gigahertz() -> FrequencyUnit {
        return to_unit(prefix: .giga, unit: .hertz)
    }
}
