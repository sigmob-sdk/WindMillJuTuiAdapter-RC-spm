// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillJuTuiAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "JuTuiAdapter", targets: ["JuTuiAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/sigmob-sdk/WindMillSDK-RC-spm.git", exact: "5.12.0"),
        .package(url: "https://git.jutuiad.cn/jutuiad/jtadsdk_spm.git", exact: "4.5.6")
    ],
    targets: [
        .binaryTarget(name: "WindMillJuTuiAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/f2c06a4122fc0cbabac7c90d24a6093cbf4ca1bc3def5dab2da827e6553473ed/WindMillJuTuiAdapter.xcframework.zip", checksum: "f2c06a4122fc0cbabac7c90d24a6093cbf4ca1bc3def5dab2da827e6553473ed"),
        .target(name: "JuTuiAdapterSupport", dependencies: [
            .target(name: "WindMillJuTuiAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "JTAdSDK", package: "jtadsdk_spm")
        ])
    ]
)
