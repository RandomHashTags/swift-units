
#if canImport(SwiftGlibc)
import SwiftGlibc
#elseif canImport(FoundationEssentials)
import FoundationEssentials
#elseif canImport(Foundation)
import Foundation
#endif

public protocol UnitValuePrecisionProtocol: Sendable, Comparable {
    static var zero: Self { get }

    init?(_ string: some StringProtocol)

    func move_decimal(_ amount: Int) -> Self

    static prefix func - (_ value: Self) -> Self


    static func + (lhs: Self, rhs: Self) -> Self
    static func += (lhs: inout Self, rhs: Self)

    static func - (lhs: Self, rhs: Self) -> Self
    static func -= (lhs: inout Self, rhs: Self)

    static func * (lhs: Self, rhs: Self) -> Self
    static func *= (lhs: inout Self, rhs: Self)

    static func / (lhs: Self, rhs: Self) -> Self
    static func /= (lhs: inout Self, rhs: Self)
}

extension Float: UnitValuePrecisionProtocol {
    public func move_decimal(_ amount: Int) -> Self {
        return self * Self(pow(10, Double(amount)))
    }
}