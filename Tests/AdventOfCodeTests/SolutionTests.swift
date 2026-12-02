import Testing

import Utils


/// Runs the real puzzle inputs, which can take a long time – run this suite on purpose.
@Suite("Lösungen", .tags(.input))
struct SolutionTests {

	@Test("Lösung", arguments: Puzzle.all, Part.allCases)
	func solution(_ puzzle: Puzzle, _ part: Part) async throws {
		guard let input = try puzzle.loadInput() else {
			withKnownIssue {
				Issue.record("Input fehlt: \(puzzle.inputPath)")
			}
			return
		}

		let result = try await part.solve(puzzle.type.init(input))
		expect(result, toMatch: part.answer(of: puzzle.type))
	}
}
