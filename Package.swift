// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "rssboard-org-rss",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "RSS Board RSS", targets: ["RSS Board RSS"]),
        .library(name: "RSS Board RSS XML", targets: ["RSS Board RSS XML"]),
        .library(name: "RSS Board RSS Foundation Integration", targets: ["RSS Board RSS Foundation Integration"]),
    ],
    traits: [
        .trait(name: "W3CXML", description: "RSS Board RSS XML: a channel as a W3C XML element")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-1123", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-xml", branch: "main"),
    ],
    targets: [
        .target(
            name: "RSS Board RSS",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .target(
            name: "RSS Board RSS XML",
            dependencies: [
                .target(name: "RSS Board RSS"),
                .product(name: "W3C XML", package: "w3c-xml"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .target(
            name: "RSS Board RSS Foundation Integration",
            dependencies: [
                .target(name: "RSS Board RSS"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 1123 Foundation Integration", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 3986 Foundation Integration", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5322 Foundation Integration", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .testTarget(
            name: "RSS Board RSS Tests",
            dependencies: [
                .target(name: "RSS Board RSS"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .testTarget(
            name: "RSS Board RSS XML Tests",
            dependencies: [
                .target(name: "RSS Board RSS"),
                .target(name: "RSS Board RSS XML"),
                .product(name: "W3C XML", package: "w3c-xml"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
            ]
        ),
        .testTarget(
            name: "RSS Board RSS Foundation Integration Tests",
            dependencies: [
                .target(name: "RSS Board RSS"),
                .target(name: "RSS Board RSS Foundation Integration"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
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
