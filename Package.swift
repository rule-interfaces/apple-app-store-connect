// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "apple-app-store-connect",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Apple App Store Connect", targets: ["Apple App Store Connect"]),
        .library(name: "Apple App Store Connect HTTP Client", targets: ["Apple App Store Connect HTTP Client"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Apple App Store Connect HTTP Client: the API's origin and the bearer token over http-client, and the delivery of a build")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "JSON"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5480", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5915", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5958", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7468", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7519", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8824", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8825", branch: "main"),
        .package(url: "https://github.com/rule-codes/nist-fips-186-5", branch: "main"),
    ],
    targets: [
        .target(
            name: "Apple App Store Connect",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 5480", package: "ietf-rfc-5480"),
                .product(name: "IETF RFC 5915", package: "ietf-rfc-5915"),
                .product(name: "IETF RFC 5958", package: "ietf-rfc-5958"),
                .product(name: "IETF RFC 7468", package: "ietf-rfc-7468"),
                .product(name: "IETF RFC 7519", package: "ietf-rfc-7519"),
                .product(name: "ISO 8824", package: "iso-8824"),
                .product(name: "ISO 8825", package: "iso-8825"),
                .product(name: "NIST FIPS 186-5", package: "nist-fips-186-5"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Apple App Store Connect HTTP Client",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .testTarget(
            name: "Apple App Store Connect Tests",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 7468", package: "ietf-rfc-7468"),
                .product(name: "NIST FIPS 186-5", package: "nist-fips-186-5"),
            ]
        ),
        .testTarget(
            name: "Apple App Store Connect HTTP Client Tests",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .target(name: "Apple App Store Connect HTTP Client"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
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
