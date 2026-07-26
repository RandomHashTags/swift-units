
/// An enum that contains all the unit types of a certain value.
public protocol UnitType: Sendable, Equatable {
    static var category: UnitCategory { get }
    
    var symbol: String { get }
}
