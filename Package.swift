// swift-tools-version: 6.1
import PackageDescription


// A new year is one number here, a `Sources/AdventOfCode<year>` folder with a `Puzzles.swift`,
// and one line in `Tests/AdventOfCodeTests/Puzzle.swift`.
let years = [2022, 2023, 2024, 2025]


let package = Package(
	name: "AdventOfCode",
	platforms: [.iOS(.v18), .macOS(.v15)],
	products: [
		.library(name: "Utils", targets: ["Utils"]),
	] + years.map {
		.library(name: "AdventOfCode\($0)", targets: ["AdventOfCode\($0)"])
	},
	targets: [
		.target(name: "Utils"),
		.testTarget(
			name: "AdventOfCodeTests",
			dependencies: [.utils] + years.map { .target(name: "AdventOfCode\($0)") }
		),
	] + years.map {
		.target(name: "AdventOfCode\($0)", dependencies: [.utils])
	}
)


extension Target.Dependency {
	static let utils: Target.Dependency = "Utils"
}
