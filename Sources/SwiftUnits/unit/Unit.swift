
public protocol Unit: Comparable {
    associatedtype TargetUnitType:UnitType
    associatedtype ValuePrecisionType:UnitValuePrecisionProtocol = Float

    var prefix: MetricPrefix { get set }
    var type: TargetUnitType { get set }
    var value: ValuePrecisionType { get set }

    init(type: TargetUnitType, value: String)
    init(type: TargetUnitType, value: ValuePrecisionType)
    init(prefix: MetricPrefix, type: TargetUnitType, value: String)
    init(prefix: MetricPrefix, type: TargetUnitType, value: ValuePrecisionType)

    func convertValue(to prefix: MetricPrefix, _ unit: TargetUnitType) -> ValuePrecisionType
    func convertValue(to unit: TargetUnitType) -> ValuePrecisionType

    func convertTo(unit: TargetUnitType) -> Self
    func convertTo(prefix: MetricPrefix, unit: TargetUnitType) -> Self
}

// MARK: Defaults
extension Unit {
    public init(type: TargetUnitType, value: String) {
        self.init(prefix: MetricPrefix.normal, type: type, value: value)
    }
    public init(type: TargetUnitType, value: ValuePrecisionType) {
        self.init(prefix: MetricPrefix.normal, type: type, value: value)
    }
    public init(prefix: MetricPrefix, type: TargetUnitType, value: String) {
        self.init(prefix: prefix, type: type, value: ValuePrecisionType(value)!)
    }
    
    public var siUnitSymbol: String {
        return prefix.siUnitSymbol + type.siUnitSymbol
    }
    
    /*public var is_zero : Bool {
        return value.is_zero // TODO: fix
    }*/
    
    public func convertValue(to prefix: MetricPrefix, _ unit: TargetUnitType) -> ValuePrecisionType {
        return self.prefix.convert(to: prefix, value: convertValue(to: unit))
    }
    public func convertTo(unit: TargetUnitType) -> Self {
        return convertTo(prefix: prefix, unit: unit)
    }
    public func convertTo(prefix: MetricPrefix, unit: TargetUnitType) -> Self {
        let value = convertValue(to: prefix, unit)
        return Self(prefix: prefix, type: unit, value: value)
    }
}

// MARK: prefixes / postfixes
extension Unit {
    public static prefix func - (item: Self) -> Self {
        return Self(prefix: item.prefix, type: item.type, value: -item.value)
    }
}