
extension ExpressibleByIntegerLiteral {
    public func electronvolts() -> EnergyUnit {
        return to_unit(unit: .electronvolt)
    }
    public func joules() -> EnergyUnit {
        return to_unit(unit: .joule)
    }
    public func kilojoules() -> EnergyUnit {
        return to_unit(prefix: .kilo, unit: .joule)
    }
}