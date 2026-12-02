//
//  File.swift
//  AdventOfCode
//
//  Created by Benjamin Böcker on 30.11.24.
//

import Foundation
import Utils


public struct Day7: Day {
	
	public init(_ input: Utils.Lines) {
		self.lines = input.lines
	}
	
	var lines: [String] = []
	

	public func part1() async throws -> String {
		var beamIndices: Set<Int> = []
		var splitCounter = 0
		
		for line in lines {
			if line == lines.first, let startIndex = line.firstIndex(of: "S") {
				
				beamIndices.insert(startIndex.utf16Offset(in: line))
			}
			
			let splitters = line.indices(of: "^")
			
			
			for split in splitters.ranges {
				let splitterIndex = split.lowerBound.utf16Offset(in: line)
				
				if beamIndices.contains(splitterIndex) {
					beamIndices.remove(splitterIndex)
					beamIndices.insert(splitterIndex - 1)
					beamIndices.insert(splitterIndex + 1)

					splitCounter += 1
				}
			}
		}
		
		return "\(splitCounter)"
	}
	
	
	public func part2() async throws -> String {
		var beams: [Beam] = []
		
		for line in lines {
			if line == lines.first, let startIndex = line.firstIndex(of: "S") {
				beams.append(Beam(path: [startIndex.utf16Offset(in: line)]))
			}
			print(line)
			let splitters = line.indices(of: "^")
			
			for split in splitters.ranges {
				let splitterIndex = split.lowerBound.utf16Offset(in: line)

				if let beamIndex = beams
					.indices(where: { $0.isAtIndex(splitterIndex) })
					.ranges
					.first {
					
					print("Split at \(splitterIndex)")
					let newBeam = beams[beamIndex.lowerBound].split(at: splitterIndex)
					beams.append(newBeam)
				}
			}

		}
		
		return "\(beams.count)"
	}
}




struct Beam: Hashable {
	var path: [Int] = []
	
	mutating func split(at index: Int) -> Beam {
		let newBeam = Beam(path: path + [index + 1])
		
		path.append(index - 1)
		
		return newBeam
	}
	
	func isAtIndex(_ index: Int) -> Bool {
		path.last == index
	}
}


// MARK: - Puzzle data
extension Day7 {

	public static let example = Example(#"""
		.......S.......
		...............
		.......^.......
		...............
		......^.^......
		...............
		.....^.^.^.....
		...............
		....^.^...^....
		...............
		...^.^...^.^...
		...............
		..^...^.....^..
		...............
		.^.^.^.^.^...^.
		...............
		"""#)

	public static let answers = Answers(example1: 21, example2: 40)
}
