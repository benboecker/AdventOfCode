import Testing

import Utils


@Suite("Beispiele")
struct ExampleTests {

	@Test("Beispiel", arguments: Puzzle.all, Part.allCases)
	func example(_ puzzle: Puzzle, _ part: Part) async throws {
		let day = puzzle.type.init(Lines(part.example(of: puzzle.type)))
		let result = try await part.solve(day)
		expect(result, toMatch: part.exampleAnswer(of: puzzle.type))
	}
}
