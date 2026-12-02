// swift-tools-version: 6.4
import PackageDescription

let days = ["day01"]

let package = Package(
    name: "aoc26",
    targets: days.map {
        .executableTarget(
            name: $0, path: $0, resources: [.copy("01.txt"), .copy("02.txt")]
        )
    }
)
