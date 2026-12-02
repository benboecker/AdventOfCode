/// `nil` means "not known yet": the test then shows the computed result instead of failing.
public struct Answers: Sendable {
	public let example1: Answer?
	public let example2: Answer?
	public let part1: Answer?
	public let part2: Answer?

	public init(example1: Answer? = nil, example2: Answer? = nil, part1: Answer? = nil, part2: Answer? = nil) {
		self.example1 = example1
		self.example2 = example2
		self.part1 = part1
		self.part2 = part2
	}
}
