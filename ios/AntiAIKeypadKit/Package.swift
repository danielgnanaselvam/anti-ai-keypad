// swift-tools-version:5.9
// SPDX-License-Identifier: Apache-2.0
import PackageDescription

let package = Package(
    name: "AntiAIKeypadKit",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [
        .library(name: "AntiAIKeypadKit", targets: ["AntiAIKeypadKit"]),
    ],
    targets: [
        // Rule: no third-party dependencies.
        .target(name: "AntiAIKeypadKit"),
        .testTarget(name: "AntiAIKeypadKitTests", dependencies: ["AntiAIKeypadKit"]),
    ]
)
