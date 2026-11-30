// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Detail",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "Detail",
            targets: ["Detail"]
        )
    ],
    dependencies: [
        .package(path: "../Common"),
        .package(url: "https://github.com/chairoel/meja-kota-core", from: "1.0.0"),
        .package(url: "https://github.com/Alamofire/Alamofire", from: "5.12.2")
    ],
    targets: [
        .target(
            name: "Detail",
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
