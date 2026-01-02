// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "CQO",
    platforms: [
        .iOS(.v13), .macOS(.v10_15), .watchOS(.v6), .tvOS(.v13)
    ],
    products: [
        .library(name: "CQO", targets: ["CQO"]),
    ],
    dependencies: [],
    targets: [
        .target(name: "CQO", dependencies: []),
        .testTarget(name: "CQOTests", dependencies: ["CQO"]),
    ]
)
