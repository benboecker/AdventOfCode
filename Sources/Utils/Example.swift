public struct Example: Sendable {
	public let part1: String
	public let part2: String

	public init(_ input: String) {
		self.init(part1: input, part2: input)
	}

	public init(part1: String, part2: String) {
		self.part1 = part1
		self.part2 = part2
	}
}
