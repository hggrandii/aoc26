import Foundation

@main
struct Day01 {
    static func main() throws {
        let path = "input/01.txt"
        let ids = try readIDs(path)
        print(part1(ids))
        let path2 = "input/02.txt"
        let ids2 = try readIDs(path2)
        print(part2(ids2))
    }

    static func readIDs(_ path: String) throws -> [Int] {
        let text = try String(contentsOfFile: path, encoding: .utf8)
        return text.split(separator: "\n").compactMap { Int($0) }
    }

    static func part1(_ ids: [Int]) -> Int {
        var counts: [Int: Int] = [:]
        for id in ids {
            counts[id, default: 0] += 1
        }
        let ranked = counts.sorted { $0.value > $1.value }
        return ranked.prefix(3).reduce(1) { $0 * $1.key }

    }

    static func part2(_ ids: [Int]) -> Int {
        var counts: [Int: Int] = [:]
        for id in ids {
            counts[id, default: 0] += 1
        }
        let ranked = counts.sorted { $0.value < $1.value }
        return ranked.prefix(3).reduce(1) { $0 * $1.key }
    }
}
