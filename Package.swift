// swift-tools-version: 5.5
import PackageDescription

let package = Package(
    name: "HappyOysterSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "HappyOysterSDK", targets: [
            "HappyOysterSDK", "HappyOysterCore", "HappyOysterWorld", "HappyOysterStream",
        ]),
        .library(name: "HappyOysterCore", targets: ["HappyOysterCore"]),
        .library(name: "HappyOysterWorld", targets: ["HappyOysterWorld", "HappyOysterCore"]),
        .library(name: "HappyOysterStream", targets: [
            "HappyOysterStream", "HappyOysterCore", "HappyOysterWorld",
        ]),
        .library(name: "HappyOysterUI", targets: ["HappyOysterUI", "HappyOysterCore", "HappyOysterWorld"]),
        // The app must integrate AliVCSDK_ARTC (7.11.0 or later), which bundles alivcffmpeg.
        .library(name: "HappyOysterStreamAliRTC", targets: [
            "HappyOysterStreamAliRTC", "HappyOysterCore", "HappyOysterWorld", "HappyOysterStream",
        ]),
    ],
    targets: [
        .binaryTarget(name: "HappyOysterSDK", path: "HappyOysterSDK.xcframework"),
        .binaryTarget(name: "HappyOysterCore", path: "HappyOysterCore.xcframework"),
        .binaryTarget(name: "HappyOysterWorld", path: "HappyOysterWorld.xcframework"),
        .binaryTarget(name: "HappyOysterStream", path: "HappyOysterStream.xcframework"),
        .binaryTarget(name: "HappyOysterUI", path: "HappyOysterUI.xcframework"),
        .binaryTarget(name: "HappyOysterStreamAliRTC", path: "HappyOysterStreamAliRTC.xcframework"),
    ]
)
