
public enum MathematicalConstant {
    /*public static func speedOfLightInAVacuum() -> SpeedUnit {
        .init(type: .metrePerSecond, value: "299792458")
    }
    public static func speedOfLightInAVacuumSquared() -> SpeedUnit {
        .init(type: .metrePerSecond, value: "89875517873681764")
    }*/

    /// Exactly `6.62607015×10^−34 Joule per Hertz`, as defined at https://en.wikipedia.org/wiki/Planck_constant .
    public static func planckConstant() -> ActionUnit {
        .init(type: .jouleSecond, value: "0.000000000000000000000000000000000662607015")
    }

    /// Exactly `160.2176634 zeptocoulombs`, as defined at https://en.wikipedia.org/wiki/Elementary_charge .
    public static func elementary_charge() -> ElectricChargeUnit {
        .init(prefix: .zepto, type: .coulomb, value: "160.2176634")
    }

    /// Exactly `273.15 degrees Kelvin`, as defined at https://en.wikipedia.org/wiki/Standard_temperature_and_pressure .
    /*public static func standard_temperature() -> TemperatureUnit {
        .init(type: .kelvin, value: "273.15")
    }*/

    /// Exactly `100 kiloPascals`, as defined at https://en.wikipedia.org/wiki/Standard_temperature_and_pressure .
    /*public static func standard_pressure() -> PressureUnit {
        .init(prefix: .kilo, type: .pascal, value: "100")
    }*/

    /// Exactly `9.80665 meters per second squared`, as defined at https://en.wikipedia.org/wiki/Gravity_of_Earth .
    public static func standard_gravity() -> AccelerationUnit {
        .init(type: .metresPerSecondPerSecond, value: "9.80665")
    }

    /// Exactly `1.380649×10^-23 Joule per Kelvin`, as defined at https://en.wikipedia.org/wiki/Boltzmann_constant .
    public static func boltzmann_constant() -> HeatCapacityUnit {
        .init(type: .joulePerKelvin, value: "0.00000000000000000000001380649")
    }
}
