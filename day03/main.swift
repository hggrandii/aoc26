import Foundation

@main
struct Day03 {
    static func main() throws {
        let program = try readProgram("01.txt")
        print(part1(program))
        let program2 = try readProgram("02.txt")
        print(part2(program2))

    }

    static func readProgram(_ name: String) throws -> String {
        guard let url = Bundle.module.url(forResource: name, withExtension: nil) else {
            throw CocoaError(.fileNoSuchFile)
        }
        return try String(contentsOf: url, encoding: .utf8)
    }

    static func part1(_ input: String) -> Int {
        let grid = input.split(separator: "\n").map { Array($0.utf8) }
        let rows = grid.count
        let cols = grid[0].count

        func isTree(_ r: Int, _ c: Int) -> Bool {
            grid[r][c] == UInt8(ascii: "#")
        }

        var count = 0
        for r in 0..<rows {
            for c in 0..<cols {
                guard isTree(r, c) else { continue }

                let limit = min(rows - r, cols - c)
                for s in 1..<limit {
                    if isTree(r, c + s) && isTree(r + s, c) && isTree(r + s, c + s) {
                        count += 1
                    }
                }

            }
        }
        return count
    }

    static func part2(_ input: String) -> Int {
        let grid = input.split(separator: "\n").map { Array($0.utf8) }
        let rows = grid.count
        let cols = grid[0].count

        func isTree(_ r: Int, _ c: Int) -> Bool {
            guard r >= 0, r < rows, c >= 0, c < cols else { return false }
            return grid[r][c] == UInt8(ascii: "#")
        }

        var count = 0
        for r in 0..<rows {
            for c in 0..<cols {
                guard isTree(r, c) else { continue }

                for dr in 0..<rows {
                    for dc in 1..<cols {
                        if isTree(r + dr, c + dc) && isTree(r + dc, c - dr)
                            && isTree(r + dr + dc, c + dc - dr)
                        {
                            count += 1
                        }
                    }
                }
            }
        }
        return count
    }
}
