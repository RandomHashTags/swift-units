// swift-tools-version:6.1

import PackageDescription

let package = Package(
    name: "swift-units",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v13),
        .iOS(.v16),
        .tvOS(.v16),
        .watchOS(.v9)
    ],
    products: [
        .library(
            name: "SwiftUnits",
            targets: ["SwiftUnits"]
        ),
    ],
    targets: [
        .target(
            name: "SwiftUnits",
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "SwiftUnitsTests",
            dependencies: ["SwiftUnits"]
        )
    ]
)
