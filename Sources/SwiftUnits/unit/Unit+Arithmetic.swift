
// MARK: Addition
extension Unit {
    public static func + (left: Self, right: Self) -> Self {
        let lhsType = left.type
        let lhsPrefix = left.prefix
        let rhsUpdated = right.convertTo(prefix: lhsPrefix, unit: lhsType)
        return Self(
            prefix: lhsPrefix,
            type: lhsType,
            value: left.value + rhsUpdated.value
        )
    }

    public static func += (left: inout Self, right: Self) {
        left = left + right
    }
}

// MARK: Subtraction
extension Unit {
    public static func - (lhs: Self, rhs: Self) -> Self {
        let lhsType = lhs.type
        let lhsPrefix = lhs.prefix
        let rhsUpdated = rhs.convertTo(prefix: lhsPrefix, unit: lhsType)
        return Self(
            prefix: lhsPrefix,
            type: lhsType,
            value: lhs.value - rhsUpdated.value
        )
    }

    public static func -= (left: inout Self, right: Self) {
        left = left - right
    }
}

// MARK: Multiplication
extension Unit {
    public static func * (lhs: Self, rhs: Self) -> Self {
        let lhsType = lhs.type
        let lhsPrefix = lhs.prefix
        let rhsUpdated = rhs.convertTo(prefix: lhsPrefix, unit: lhsType)
        return Self(
            prefix: lhsPrefix,
            type: lhsType,
            value: lhs.value * rhsUpdated.value
        )
    }
}

extension Unit {
    public static func * (left: Self, right: ValuePrecisionType) -> Self {
        var copy = left
        copy.value *= right
        return copy
    }
    public static func * (left: ValuePrecisionType, right: Self) -> Self {
        var copy = right
        copy.value *= left
        return copy
    }

    /*public static func * (left: Self, right: HugeInt) -> Self {
        return left * right.to_float // TODO: fix
    }
    public static func * (left: HugeInt, right: Self) -> Self {
        return right * left.to_float
    }*/
}

// MARK: Division
extension Unit {
    public static func / (left: Self, right: ValuePrecisionType) -> Self {
        var copy = left
        copy.value = copy.value / right
        return copy
    }
}
