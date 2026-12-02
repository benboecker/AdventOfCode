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
		self.sequence = input[0]
	}
	
	let sequence: String
	
	public func part1() async throws -> String {




		throw AdventError.generic("No solution found")
	}
	
	public func part2() async throws -> String {


		throw AdventError.generic("No solution found")
	}
}


// MARK: - Puzzle data
extension Day7 {

	public static let example = Example(#"""
		$ cd /
		$ ls
		dir a
		14848514 b.txt
		8504156 c.dat
		dir d
		$ cd a
		$ ls
		dir e
		29116 f
		2557 g
		62596 h.lst
		$ cd e
		$ ls
		584 i
		$ cd ..
		$ cd ..
		$ cd d
		$ ls
		4060174 j
		8033020 d.log
		5626152 d.ext
		7214296 k
		"""#)

	public static let answers = Answers(example1: 95437)
}
