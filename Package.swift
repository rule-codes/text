// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "text",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Text", targets: ["Text"]),

        .library(name: "Text Foundation Integration", targets: ["Text Foundation Integration"]),
        .library(name: "Text Test Support", targets: ["Text Test Support"]),
    ],
    traits: [
        .trait(name: "Casing", description: "Casing integration"),

        .trait(name: "Byte", description: "Byte scanning for text line maps"),
        .trait(name: "Ownership", description: "Borrowed text representation", enabledTraits: ["Byte"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ownership", branch: "main"),

        .package(url: "https://github.com/rule-codes/carrier", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/difference",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/interval",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Text",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Difference", package: "difference"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Interval", package: "interval"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/Text"
        ),

        .target(
            name: "Text Foundation Integration",
            dependencies: [
                .target(name: "Text")
            ],
            path: "Sources/Text Foundation Integration"
        ),
        .target(
            name: "Text Test Support",
            dependencies: [
                .target(name: "Text"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Text Tests",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Ownership", package: "ownership"),
                .target(name: "Text"),
                .target(name: "Text Test Support"),
                .product(name: "Difference", package: "difference"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Text Tests"
        ),
        .testTarget(
            name: "Consolidated Text Carrier Tests",
            dependencies: [
                .target(name: "Text"), .product(name: "Carrier", package: "carrier"),
            ],
            path: "Tests/Consolidated swift-text-carrier"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
