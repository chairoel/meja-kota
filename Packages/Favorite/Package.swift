// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Favorite",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "Favorite",
            targets: ["Favorite"]
        )
    ],
    dependencies: [
        .package(path: "../Common"),
        .package(path: "../Core"),
        .package(url: "https://github.com/realm/realm-swift", from: "20.0.6")
    ],
    targets: [
        .target(
            name: "Favorite",
            dependencies: [
                "Common",
                "Core",
                .product(name: "RealmSwift", package: "realm-swift")
            ],
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
