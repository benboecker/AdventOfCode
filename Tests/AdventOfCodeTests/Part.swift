import Testing

import Utils


enum Part: Int, Sendable, CaseIterable {
	case one = 1
	case two = 2
}


// MARK: - Public methods and properties
extension Part {

	func solve(_ day: any Day) async throws -> String {
		switch self {
		case .one: try await day.part1()
		case .two: try await day.part2()
		}
	}

	func example(of type: any Day.Type) -> String {
		switch self {
		case .one: type.example.part1
		case .two: type.example.part2
		}
	}

	func exampleAnswer(of type: any Day.Type) -> Answer? {
		switch self {
		case .one: type.answers.example1
		case .two: type.answers.example2
		}
	}

	func answer(of type: any Day.Type) -> Answer? {
		switch self {
		case .one: type.answers.part1
		case .two: type.answers.part2
		}
	}
}


// MARK: - CustomTestStringConvertible
extension Part: CustomTestStringConvertible {

	var testDescription: String {
		"Teil \(rawValue)"
	}
}
