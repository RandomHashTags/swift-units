
extension ExpressibleByIntegerLiteral {
    public func wavelength() -> FrequencyUnit {
        return to_unit(unit: .wavelength)
    }
    public func hertz() -> FrequencyUnit {
        return to_unit(unit: .hertz)
    }
    public func megahertz() -> FrequencyUnit {
        return to_unit(prefix: .mega, unit: .hertz)
    }
    public func gigahertz() -> FrequencyUnit {
        return to_unit(prefix: .giga, unit: .hertz)
    }
}