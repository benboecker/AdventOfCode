public struct Answer: Sendable, Hashable {
	public let value: String

	public init(_ value: String) {
		self.value = value
	}
}


// MARK: - ExpressibleByIntegerLiteral
extension Answer: ExpressibleByIntegerLiteral {

	public init(integerLiteral value: Int) {
		self.init(String(value))
	}
}


// MARK: - ExpressibleByStringLiteral
extension Answer: ExpressibleByStringLiteral {

	public init(stringLiteral value: String) {
		self.init(value)
	}
}


// MARK: - CustomStringConvertible
extension Answer: CustomStringConvertible {

	public var description: String {
		value
	}
}
