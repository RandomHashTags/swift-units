
extension ExpressibleByIntegerLiteral {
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