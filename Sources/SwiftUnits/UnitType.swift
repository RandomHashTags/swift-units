
/// Protocol where conformanes should contain all the unit types of a certain value.
public protocol UnitType: Sendable, Equatable {
    /// The unit category this container represents.
    static var category: UnitCategory { get }

    var siUnitSymbol: String { get }
}
