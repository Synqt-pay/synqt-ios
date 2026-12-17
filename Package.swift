// swift-tools-version:5.9
import PackageDescription
import Foundation

// synqt-ios-core from GitHub, like an app gets it. `SYNQT_LOCAL=1 swift build` uses the `ios-core` checkout next to this repo instead.
let local = ProcessInfo.processInfo.environment["SYNQT_LOCAL"] == "1"
// Package identity: the folder name for a path, the URL's last component for a git URL.
let core: (dependency: Package.Dependency, identity: String) = local
    ? (.package(path: "../ios-core"), "ios-core")
    : (.package(url: "https://github.com/synqt-pay/synqt-ios-core.git", .upToNextMinor(from: "0.1.0")), "synqt-ios-core")

let package = Package(
    name: "SynqtUI",
    defaultLocalization: "en",
    // macOS only so the package builds and its tests run on a Mac; the payment sheet is presented on iOS.
    platforms: [.iOS(.v15), .macOS(.v12)],
    // SynqtUI is the payment sheet and its forms, which needs SynqtCore (the models and client, from synqt-ios-core).
    // SynqtSDK is the umbrella that re-exports both, so one import still gives an app everything. The module is
    // SynqtSDK, not Synqt, so apps can write SynqtSDK.Money: a module named like its Synqt type can't be qualified.
    products: [
        .library(name: "SynqtSDK", targets: ["SynqtSDK"]),
        .library(name: "SynqtUI", targets: ["SynqtUI"]),
    ],
    dependencies: [core.dependency],
    targets: [
        .target(name: "SynqtUI", dependencies: [.product(name: "SynqtCore", package: core.identity)], resources: [.process("Resources")]),
        .target(name: "SynqtSDK", dependencies: ["SynqtUI", .product(name: "SynqtCore", package: core.identity)]),
        .testTarget(name: "SynqtSDKTests", dependencies: ["SynqtUI", .product(name: "SynqtCore", package: core.identity)]),
    ]
)
