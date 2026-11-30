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
        .package(url: "https://github.com/chairoel/meja-kota-core", from: "1.0.0"),
        .package(url: "https://github.com/realm/realm-swift", from: "20.0.6")
    ],
    targets: [
        .target(
            name: "Favorite",
            dependencies: [
                "Common",
                .product(name: "Core", package: "meja-kota-core"),
                .product(name: "RealmSwift", package: "realm-swift")
            ],
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
