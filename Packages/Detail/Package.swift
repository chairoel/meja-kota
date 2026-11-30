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
        .package(path: "../Core"),
        .package(url: "https://github.com/Alamofire/Alamofire", from: "5.12.2")
    ],
    targets: [
        .target(
            name: "Detail",
            dependencies: [
                "Common",
                "Core",
                "Alamofire"
            ],
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
