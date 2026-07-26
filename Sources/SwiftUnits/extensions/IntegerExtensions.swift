
let lookupTable:[10 of Character] = [
    "⁰",
    "¹",
    "²",
    "³",
    "⁴",
    "⁵",
    "⁶",
    "⁷",
    "⁸",
    "⁹"
]

extension BinaryInteger {
    var asSuperscript : String {
        let values = String.init(describing: self).map({
            lookupTable[Int(truncatingIfNeeded: $0.asciiValue! - 48)]
        })
        return String(values)
    }
}
