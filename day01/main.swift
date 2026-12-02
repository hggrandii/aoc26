import Foundation
import hm

@main
struct Day01 {
    static func main() throws {
        let path = "01.txt"
        let ids = try readIDs(path)
        print(part1(ids))
        let path2 = "02.txt"
        let ids2 = try readIDs(path2)
        print(part2(ids2))
    }

    static func readIDs(_ name: String) throws -> [Int] {
        guard let url = Bundle.module.url(forResource: name, withExtension: nil) else {
            throw CocoaError(.fileNoSuchFile)
        }
        let text = try String(contentsOf: url, encoding: .utf8)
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
