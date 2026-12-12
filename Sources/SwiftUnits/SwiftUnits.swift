
// MARK: Convenience conversions
extension ExpressibleByIntegerLiteral {
    public func toUnit<T: Unit>(prefix: MetricPrefix = .normal, unit: T.TargetUnitType) -> T {
        return T.init(prefix: prefix, type: unit, value: "\(self)")
    }
}
extension ExpressibleByFloatLiteral {
    public func toUnit<T: Unit>(prefix: MetricPrefix = .normal, unit: T.TargetUnitType) -> T {
        return T.init(prefix: prefix, type: unit, value: "\(self)")
    }
}

// MARK: ExpressibleByIntegerLiteral
extension ExpressibleByIntegerLiteral {
    // MARK: AccelerationUnit
    public func metresPerSecondSquared() -> AccelerationUnit {
        return toUnit(unit: .metresPerSecondPerSecond)
    }
    
    // MARK: ActionUnit
    public func jouleSeconds() -> ActionUnit {
        return toUnit(unit: .jouleSecond)
    }
    
    // MARK: DensityUnit
    public func kilogramsPerCubicMetre() -> DensityUnit {
        return toUnit(unit: .kilogramPerCubicMetre)
    }
    public func gramsPerCubmicCentimetre() -> DensityUnit {
        return toUnit(unit: .gramPerCubicCentimetre)
    }
    
    // MARK: ElectricChargeUnit
    public func coulombs() -> ElectricChargeUnit {
        return toUnit(unit: .coulomb)
    }
    
    // MARK: ForceUnit
    public func newtons() -> ForceUnit {
        return toUnit(unit: .newton)
    }
}

// MARK: ExpressibleByFloatLiteral
extension ExpressibleByFloatLiteral {
    // MARK: AccelerationUnit
    public func metresPerSecondSquared() -> AccelerationUnit {
        return toUnit(unit: .metresPerSecondPerSecond)
    }
    
    // MARK: ActionUnit
    public func jouleSeconds() -> ActionUnit {
        return toUnit(unit: .jouleSecond)
    }
    
    // MARK: DensityUnit
    public func kilogramsPerCubicMetre() -> DensityUnit {
        return toUnit(unit: .kilogramPerCubicMetre)
    }
    public func gramsPerCubmicCentimetre() -> DensityUnit {
        return toUnit(unit: .gramPerCubicCentimetre)
    }
    
    // MARK: ElectricChargeUnit
    public func coulombs() -> ElectricChargeUnit {
        return toUnit(unit: .coulomb)
    }
    
    // MARK: EnergyUnit
    public func electronvolts() -> EnergyUnit {
        return toUnit(unit: .electronvolt)
    }
    public func joules() -> EnergyUnit {
        return toUnit(unit: .joule)
    }
    public func kilojoules() -> EnergyUnit {
        return toUnit(prefix: .kilo, unit: .joule)
    }
    
    // MARK: ForceUnit
    public func newtons() -> ForceUnit {
        return toUnit(unit: .newton)
    }
    
    // MARK: FrequencyUnit
    public func wavelength() -> FrequencyUnit {
        return toUnit(unit: .wavelength)
    }
    public func hertz() -> FrequencyUnit {
        return toUnit(unit: .hertz)
    }
    public func megahertz() -> FrequencyUnit {
        return toUnit(prefix: .mega, unit: .hertz)
    }
    public func gigahertz() -> FrequencyUnit {
        return toUnit(prefix: .giga, unit: .hertz)
    }
}