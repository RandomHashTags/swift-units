
extension Unit {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        guard lhs.prefix == rhs.prefix else {
            return lhs.prefix.rawValue < rhs.prefix.rawValue
        }
        guard lhs.type == rhs.type else {
            return lhs.value < rhs.convertValue(to: lhs.type)
        }
        return lhs.value < rhs.value
    }

    public static func <= (lhs: Self, rhs: Self) -> Bool {
        guard lhs.prefix == rhs.prefix else {
            return lhs.prefix.rawValue <= rhs.prefix.rawValue
        }
        guard lhs.type == rhs.type else {
            return lhs.value <= rhs.convertValue(to: lhs.type)
        }
        return lhs.value <= rhs.value
    }
}

extension Unit {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        return lhs.prefix == rhs.prefix && lhs.type == rhs.type && lhs.value == rhs.value
    }
}

extension Unit {
    public static func > (lhs: Self, rhs: Self) -> Bool {
        guard lhs.prefix == rhs.prefix else {
            return lhs.prefix.rawValue > rhs.prefix.rawValue
        }
        guard lhs.type == rhs.type else {
            return lhs.value > rhs.convertValue(to: lhs.type)
        }
        return lhs.value > rhs.value
    }

    public static func >= (lhs: Self, rhs: Self) -> Bool {
        guard lhs.prefix == rhs.prefix else {
            return lhs.prefix.rawValue >= rhs.prefix.rawValue
        }
        guard lhs.type == rhs.type else {
            return lhs.value >= rhs.convertValue(to: lhs.type)
        }
        return lhs.value >= rhs.value
    }
}