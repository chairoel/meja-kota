// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Home",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "Home",
            targets: ["Home"]
        )
    ],
    dependencies: [
        .package(path: "../Common"),
        .package(url: "https://github.com/chairoel/meja-kota-core", from: "1.0.0"),
        .package(url: "https://github.com/Alamofire/Alamofire", from: "5.12.2")
    ],
    targets: [
        .target(
            name: "Home",
            dependencies: [
                "Common",
                .product(name: "Core", package: "meja-kota-core"),
                "Alamofire"
            ],
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
