// swift-tools-version: 6.4
import PackageDescription

let days = ["day01", "day02", "day03"]
let zigLib = "\(Context.packageDirectory)/zig-out/lib"

let dayTargets: [Target] = days.map {
    .executableTarget(
        name: $0,
        dependencies: ["hm"],
        path: $0,
        resources: [.copy("01.txt"), .copy("02.txt")],
        linkerSettings: [.unsafeFlags(["-L\(zigLib)"])]
    )
}

let package = Package(
    name: "aoc26",
    targets: [.systemLibrary(name: "hm", path: "include")] + dayTargets
)
