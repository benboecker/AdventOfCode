import Testing

import Utils


extension Tag {
	@Tag static var input: Self
}


/// Without a known answer the result is reported as a known issue, so it shows up in
/// Xcode next to the test without turning the run red.
func expect(_ result: String, toMatch answer: Answer?, sourceLocation: SourceLocation = #_sourceLocation) {
	guard let answer else {
		withKnownIssue {
			Issue.record("Noch keine Antwort hinterlegt. Ergebnis: \(result)", sourceLocation: sourceLocation)
		}
		return
	}
	#expect(result == answer.value, sourceLocation: sourceLocation)
}
