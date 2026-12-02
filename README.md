# Advent of Code

Meine Lösungen für [Advent of Code](https://adventofcode.com), als Swift Package.

## Aufbau

```
Sources/Utils/                 Day-Protokoll, Lines, Grid, Vector, Extensions
Sources/AdventOfCode2025/      ein Jahr = ein Modul
  Day7.swift                   Lösung + Beispiel + erwartete Antworten
  Puzzles.swift                Registry: welche Tage es gibt
Tests/AdventOfCodeTests/       ein parametrisierter Test für alle Tage
Inputs/2025/07.txt             echte Inputs – gitignored, nicht veröffentlichen
```

## Neuer Tag

1. `Sources/AdventOfCode2025/Day8.swift` anlegen:

   ```swift
   import Foundation
   import Utils


   public struct Day8: Day {

   	public init(_ input: Lines) {
   	}

   	public func part1() async throws -> String {
   		""
   	}

   	public func part2() async throws -> String {
   		""
   	}
   }


   // MARK: - Puzzle data
   extension Day8 {

   	public static let example = Example(#"""
   		…Beispiel aus dem Rätseltext…
   		"""#)

   	public static let answers = Answers(example1: 0)
   }
   ```

   Hat Teil 2 ein eigenes Beispiel: `Example(part1: …, part2: …)`.

2. In `Puzzles.swift` eintragen: `8: Day8.self,`
3. Input von der Rätselseite nach `Inputs/2025/08.txt` speichern.

## Tests

| Suite | Was | Dauer |
|---|---|---|
| **Beispiele** | alle Tage und Teile gegen das Beispiel | Millisekunden |
| **Lösungen** (Tag `input`) | alle Tage und Teile gegen den echten Input | je nach Tag lang – gezielt starten |

In Xcode: Destination **My Mac**, dann über die Raute neben einer Suite oder einem einzelnen
Tag/Teil im Test Navigator starten. Das geteilte Scheme testet im **Release**-Build, weil Debug für
Advent of Code oft 10–100× langsamer ist. Zum Debuggen im Scheme auf Debug umstellen.

Ohne Xcode:

```sh
swift test --filter ExampleTests              # schnell
swift test -c release --filter SolutionTests  # echte Inputs
```

**Noch keine Antwort?** Steht in `Answers` für einen Teil `nil`, wird der Test nicht rot, sondern
als *known issue* mit dem berechneten Ergebnis markiert („Noch keine Antwort hinterlegt. Ergebnis:
1234“). Einreichen, bei Erfolg in `Answers` eintragen, ab dann ist es ein Regressionstest.

## Neues Jahr

1. Jahreszahl in `years` in `Package.swift` ergänzen
2. `Sources/AdventOfCode2026/Puzzles.swift` anlegen (wie in den anderen Jahren)
3. Das Jahr in `Puzzle.all` in `Tests/AdventOfCodeTests/Puzzle.swift` ergänzen
