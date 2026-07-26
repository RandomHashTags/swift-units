
public enum UnitCategory: String, Sendable, CaseIterable {
    case acceleration
    case action
    case area
    case density
    case electricCharge
    case electricCurrent
    case electricPotential
    case electricPower
    case electricResistance
    case energy
    case force
    case frequency
    case heatCapacity
    case illuminance
    case length
    case luminousFlux
    case luminousIntensity
    case magneticInduction
    case mass
    case pressure
    case speed
    case substance
    case temperature
    case time
    //case volume // TODO: support
    
    var unitType : any UnitType.Type {
        switch self {
        case .acceleration: return AccelerationUnitType.self
        case .action: return ActionUnitType.self
        case .area: return AreaUnitType.self
        case .density: return DensityUnitType.self
        case .electricCharge: return ElectricChargeUnitType.self
        case .electricCurrent: return ElectricCurrentUnitType.self
        case .electricPotential: return ElectricPotentialUnitType.self
        case .electricPower: return ElectricPowerUnitType.self
        case .electricResistance: return ElectricResistanceUnitType.self
        case .energy: return EnergyUnitType.self
        case .force: return ForceUnitType.self
        case .frequency: return FrequencyUnitType.self
        case .heatCapacity: return HeatCapacityUnitType.self
        case .illuminance: return IlluminanceUnitType.self
        case .length: return LengthUnitType.self
        case .luminousFlux: return LuminousFluxUnitType.self
        case .luminousIntensity: return LuminousIntensityUnitType.self
        case .magneticInduction: return MagneticInductionUnitType.self
        case .mass: return MassUnitType.self
        case .pressure: return PressureUnitType.self
        case .speed: return SpeedUnitType.self
        case .substance: return SubstanceUnitType.self
        case .temperature: return TemperatureUnitType.self
        case .time: return TimeUnitType.self
        //case .volume: return VolumeUnitType.self
        }
    }
}
