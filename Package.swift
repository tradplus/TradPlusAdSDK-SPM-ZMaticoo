// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TradPlusZMaticooAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusZMaticooAdapter",
            targets: ["TradPlusZMaticooAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .upToNextMinor(from: "15.21.0")
        ),
        .package(
            url: "https://github.com/cloudadrd/zMaticooPodSpec.git",
            .exact("2.3.3")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusZMaticooAdapter",
            dependencies: [
                .target(name: "TPZMaticooAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "MaticooSDK", package: "zMaticooPodSpec"),
            ],
            path: ".",
            sources: ["Sources/TradPlusZMaticooAdapter/TradPlusZMaticooAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPZMaticooAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-ZMaticoo/releases/download/15.21.0/TPZMaticooAdapter-15.21.0.xcframework.zip",
            checksum: "75749442bfdc69fa42688038241a4ccae5ca67fc7c9a8f8eb4501621a427184a"
        ),
    ]
)
