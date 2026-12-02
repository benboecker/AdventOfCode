import Utils


public enum Puzzles {
	public static let year = 2023

	public static let days: [Int: any Day.Type] = [
		1: Day1.self,
		2: Day2.self,
		3: Day3.self,
		4: Day4.self,
		5: Day5.self,
		6: Day6.self,
		7: Day7.self,
		8: Day8.self,
		9: Day9.self,
	]
}
