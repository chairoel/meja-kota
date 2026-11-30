// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Common",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "Common",
            targets: ["Common"]
        )
    ],
    targets: [
        .target(
            name: "Common",
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
