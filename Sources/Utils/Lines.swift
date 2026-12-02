import Foundation


public struct Lines: Hashable, Sendable {
	public let lines: [String]

	/// A single trailing newline does not produce an empty last line, so a file and a
	/// multi-line string literal with the same content yield the same lines.
	public init(_ text: String) {
		var lines = text.components(separatedBy: .newlines)
		if lines.last == "" {
			lines.removeLast()
		}
		self.lines = lines
	}

	public init(contentsOf url: URL) throws {
		self.init(try String(contentsOf: url, encoding: .utf8))
	}
}


// MARK: - Public methods and properties
public extension Lines {

	var count: Int {
		lines.count
	}

	subscript(_ index: Int) -> String {
		lines[index]
	}
}


// MARK: - Sequence
extension Lines: Sequence {

	public func makeIterator() -> IndexingIterator<[String]> {
		lines.makeIterator()
	}
}
