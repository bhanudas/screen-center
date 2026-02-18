// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "ScreenCenter",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "ScreenCenter",
            path: "Sources"
        )
    ]
)
