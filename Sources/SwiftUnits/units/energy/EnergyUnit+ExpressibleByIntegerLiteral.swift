
extension ExpressibleByIntegerLiteral {
    public func electronvolts() -> EnergyUnit {
        return toUnit(unit: .electronvolt)
    }
    public func joules() -> EnergyUnit {
        return toUnit(unit: .joule)
    }
    public func kilojoules() -> EnergyUnit {
        return toUnit(prefix: .kilo, unit: .joule)
    }
}