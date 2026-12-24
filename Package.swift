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
            url: "https://github.com/dannyhaak/TagDataTranslation/releases/download/v4.0.2/TagDataTranslation.xcframework.zip",
            checksum: "9477b64ca87071601c984ca2aeabeabde477623925d0a4cecaba69edf83b7dc6"
        )
    ]
)
