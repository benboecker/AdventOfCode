import Foundation


public protocol Day: SendableMetatype {
	static var example: Example { get }
	static var answers: Answers { get }

	init(_ input: Lines)

	func part1() async throws -> String
	func part2() async throws -> String
}


public enum AdventError: Error, CustomStringConvertible {
	case generic(String)

	public var description: String {
		switch self {
		case .generic(let message): message
		}
	}
}
