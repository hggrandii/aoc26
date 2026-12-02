import Foundation
import hm

@main
struct Day02 {
    static func main() throws {
        let program = try readProgram("01.txt")
        print(part1(program))
        print(part2(program))
    }

    static func readProgram(_ name: String) throws -> String {
        guard let url = Bundle.module.url(forResource: name, withExtension: nil) else {
            throw CocoaError(.fileNoSuchFile)
        }
        return try String(contentsOf: url, encoding: .utf8)
    }

    static func makePositions() -> OpaquePointer? {
        let positions = hm_create()
        for (i, color) in "roygbv".utf8.enumerated() {
            hm_put(positions, Int64(color), Int64(i))
        }
        return positions
    }

    static func part1(_ program: String) -> Int {
        let positions = makePositions()
        defer { hm_destroy(positions) }

        var current: Int64 = 0
        var total: Int64 = 0
        for byte in program.utf8 {
            var target: Int64 = 0
            guard hm_get(positions, Int64(byte), &target) else { continue }
            total += (target - current + 5) % 6 + 1
            current = target
        }
        return Int(total)
    }

    static func part2(_ program: String) -> Int {
        let positions = makePositions()
        defer { hm_destroy(positions) }

        let counts = hm_create()
        defer { hm_destroy(counts) }
        var remaining = 0
        for byte in program.utf8 {
            var color: Int64 = 0
            guard hm_get(positions, Int64(byte), &color) else { continue }
            var found = false
            guard let slot = hm_get_or_put(counts, color, &found) else {
                fatalError("oom")
            }
            slot.pointee = found ? slot.pointee + 1 : 1
            remaining += 1
        }

        var current: Int64 = 0
        var total = 0
        while remaining > 0 {
            for distance in stride(from: 6, through: 1, by: -1) {
                let target = (current + Int64(distance)) % 6
                guard let slot = hm_get_ptr(counts, target), slot.pointee > 0 else { continue }
                slot.pointee -= 1
                total += distance
                current = target
                remaining -= 1
                break
            }
        }

        return total
    }
}
