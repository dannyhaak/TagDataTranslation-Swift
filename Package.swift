// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TagDataTranslation",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "TagDataTranslation",
            targets: ["TagDataTranslation", "TagDataTranslationBinary"]
        )
    ],
    targets: [
        .target(
            name: "TagDataTranslation",
            dependencies: ["TagDataTranslationBinary"],
            path: "Sources/TagDataTranslation",
            exclude: ["include"],
            linkerSettings: [
                .linkedLibrary("c++"),
                .linkedLibrary("icucore"),
                .linkedLibrary("z"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("CryptoKit"),
                .linkedFramework("Foundation"),
                .linkedFramework("GSS"),
                .linkedFramework("Network"),
                .linkedFramework("Security")
            ]
        ),
        .testTarget(
            name: "TagDataTranslationTests",
            dependencies: ["TagDataTranslation"]
        ),
        .binaryTarget(
            name: "TagDataTranslationBinary",
            url: "https://github.com/dannyhaak/TagDataTranslation/releases/download/v4.1.0/TagDataTranslation.xcframework.zip",
            checksum: "c314ac7a68a4093e86ac64103354b56c2ce4c31204202c3c058170f21f43b4eb"
        )
    ]
)
