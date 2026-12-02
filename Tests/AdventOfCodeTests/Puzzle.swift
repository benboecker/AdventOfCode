import Foundation
import Testing

import Utils
import AdventOfCode2022
import AdventOfCode2023
import AdventOfCode2024
import AdventOfCode2025


struct Puzzle: Sendable {
	let year: Int
	let day: Int
	let type: any Day.Type
}


// MARK: - Public methods and properties
extension Puzzle {

	static let all: [Puzzle] = [
		(AdventOfCode2022.Puzzles.year, AdventOfCode2022.Puzzles.days),
		(AdventOfCode2023.Puzzles.year, AdventOfCode2023.Puzzles.days),
		(AdventOfCode2024.Puzzles.year, AdventOfCode2024.Puzzles.days),
		(AdventOfCode2025.Puzzles.year, AdventOfCode2025.Puzzles.days),
	]
	.flatMap { year, days in
		days.map { Puzzle(year: year, day: $0.key, type: $0.value) }
	}
	.sorted { ($0.year, $0.day) > ($1.year, $1.day) }

	/// Puzzle inputs are personal and must not be published, so they live in the
	/// gitignored `Inputs/` folder at the package root instead of the test bundle.
	var inputPath: String {
		String(format: "Inputs/%d/%02d.txt", year, day)
	}

	func loadInput() throws -> Lines? {
		let url = URL(filePath: #filePath)
			.deletingLastPathComponent()
			.deletingLastPathComponent()
			.deletingLastPathComponent()
			.appending(path: inputPath)

		guard FileManager.default.fileExists(atPath: url.path()) else {
			return nil
		}
		return try Lines(contentsOf: url)
	}
}


// MARK: - CustomTestStringConvertible
extension Puzzle: CustomTestStringConvertible {

	var testDescription: String {
		"\(year) · Tag \(day)"
	}
}
