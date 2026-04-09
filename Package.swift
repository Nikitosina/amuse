// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "amuse",
    platforms: [
        .macOS(.v11)
    ],
    dependencies: [
        .package(url: "https://github.com/rensbreur/SwiftTUI.git", branch: "main")
    ],
    targets: [
        .executableTarget(
            name: "amuse",
            dependencies: [
                "SwiftTUI"
            ],
            swiftSettings: [.swiftLanguageMode(.v5)],
            linkerSettings: [.linkedFramework("iTunesLibrary")]
        ),
    ]
)
