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
        .library(name: "Apple App Store Connect", targets: ["Apple App Store Connect"])
    ],
    dependencies: [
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
