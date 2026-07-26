
public protocol Unit: Comparable {
    associatedtype TargetUnitType:UnitType
    associatedtype FloatType:FloatPrecisionProtocol = Float
    
    var prefix: MetricPrefix { get set }
    var type: TargetUnitType { get set }
    var value: FloatType { get set }
    
    init(type: TargetUnitType, value: String)
    init(type: TargetUnitType, value: FloatType)
    init(prefix: MetricPrefix, type: TargetUnitType, value: String)
    init(prefix: MetricPrefix, type: TargetUnitType, value: FloatType)
    
    mutating func convert_to_unit(_ unit: TargetUnitType)

    func convertValue(to prefix: MetricPrefix, _ unit: TargetUnitType) -> FloatType
    func convertValue(to unit: TargetUnitType) -> FloatType

    func convertTo(unit: TargetUnitType) -> Self
    func convertTo(prefix: MetricPrefix, unit: TargetUnitType) -> Self
}

// MARK: Defaults
extension Unit {
    public init(type: TargetUnitType, value: String) {
        self.init(prefix: MetricPrefix.normal, type: type, value: value)
    }
    public init(type: TargetUnitType, value: FloatType) {
        self.init(prefix: MetricPrefix.normal, type: type, value: value)
    }
    public init(prefix: MetricPrefix, type: TargetUnitType, value: String) {
        self.init(prefix: prefix, type: type, value: FloatType(value)!)
    }
    
    public var symbol: String {
        return prefix.symbol + type.symbol
    }
    
    /*public var is_zero : Bool {
        return value.is_zero // TODO: fix
    }*/
    
    public mutating func convert_to_unit(_ unit: TargetUnitType) {
        // TODO: finish
    }
    
    public func convertValue(to prefix: MetricPrefix, _ unit: TargetUnitType) -> FloatType {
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