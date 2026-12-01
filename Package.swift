// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "AMRAdapterIronsource",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "AMRAdapterIronsource",
            targets: ["AMRAdapterIronsource"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.5.84"),
        .package(url: "https://github.com/ironsource-mobile/Unity-Mediation-iAds-Swift-Package.git", from: "9.8.0")
    ],
    targets: [
        .target(
            name: "AMRAdapterIronsource",
            dependencies: [
                "AMRAdapterIronsourceLib",
                .product(name: "UnityMediationSDK", package: "Unity-Mediation-iAds-Swift-Package"),
                .product(name: "AMRSDK", package: "AMR-IOS-SDK")
            ],
            path: "AMRAdapterIronsource",
            exclude: ["Libs"],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "AMRAdapterIronsourceLib",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-IRONSOURCE/releases/download/9.8.0/AMRAdapterIronsource.xcframework.zip",
            checksum: "a637c944815e78f6ecbc94caf34302c45754a742f6f777601b6e1ff0b8d9bd97"
        )
    ]
)
