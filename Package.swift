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
            .exact("15.20.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-ZMaticoo/releases/download/15.20.0/TPZMaticooAdapter-15.20.0.xcframework.zip",
            checksum: "d4390c530b8e40afd94678f68828c8e11fc6d552a70dfdca86d13afeb3a9eb37"
        ),
    ]
)
