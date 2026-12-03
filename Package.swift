// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "EmblaCore",
    platforms: [.iOS(.v18), .macOS(.v15)],
    products: [
        .library(name: "EmblaCore", targets: ["EmblaCore"]),
        .library(name: "EmblaRuntime", targets: ["EmblaRuntime"]),
        .library(name: "EmblaPresentation", targets: ["EmblaPresentation"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/sevren-ai/embla-metal",
            revision: "9afe93bb4354cd69e0ddbad5bf53712a000c74aa"),
        .package(
            url: "https://github.com/jpsim/Yams",
            exact: "6.2.2"),
    ],
    targets: [
        .target(
            name: "EmblaCore",
            resources: [
                .copy("Resources/model-manifest.json"), .copy("Resources/model-manifest-1-1.json"),
                .copy("Resources/Yams-LICENSE"),
            ]),
        .testTarget(name: "EmblaCoreTests", dependencies: ["EmblaCore"]),
        .target(
            name: "EmblaRuntime",
            dependencies: [
                "EmblaCore", .product(name: "EmblaChat", package: "embla-metal"),
                .product(name: "EmblaMetal", package: "embla-metal"),
            ]),
        .target(name: "EmblaPresentation", dependencies: ["EmblaCore", "EmblaRuntime", "Yams"]),
        .testTarget(
            name: "EmblaPresentationTests",
            dependencies: ["EmblaPresentation", "EmblaCore", "EmblaRuntime"]),
    ]
)
