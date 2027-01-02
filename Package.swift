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
        .library(name: "Apple App Store Connect Token", targets: ["Apple App Store Connect Token"]),
        .library(name: "Apple App Store Connect HTTP Client", targets: ["Apple App Store Connect HTTP Client"]),
        .library(name: "Apple App Store Connect Release", targets: ["Apple App Store Connect Release"]),
        .library(name: "Apple App Store Connect Test Support", targets: ["Apple App Store Connect Test Support"]),
    ],
    traits: [
        .trait(name: "Token", description: "Apple App Store Connect Token: the private key and the signed bearer token"),
        .trait(
            name: "HTTPClient",
            description: "Apple App Store Connect HTTP Client: the API's origin and the bearer token over http-client, and the delivery of a build",
            enabledTraits: ["Token"]
        ),
        .trait(
            name: "Release",
            description: "Apple App Store Connect Release: the answer to release's upload contract, over the delivery of a build",
            enabledTraits: ["HTTPClient"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/apple-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "JSON", "Either"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros", "IETF_RFC_3339", "IETF_RFC_3986", "ISO_9945", "Microsoft_Windows_32", "Version"]),
        .package(url: "https://github.com/rule-codes/version", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-9945", branch: "main", traits: ["File"]),
        .package(url: "https://github.com/rule-codes/microsoft-windows-32", branch: "main", traits: ["File"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-1952", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2104", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5480", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5915", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5958", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7468", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7515", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7518", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8824-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8825-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
        .package(url: "https://github.com/rule-codes/nist-fips-186", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/path", branch: "main"),
        .package(url: "https://github.com/rule-codes/plist", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/file-system",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["Release"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/release",
            branch: "main",
            traits: [.trait(name: "App", condition: .when(traits: ["Release"]))]
        ),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Apple App Store Connect",
            dependencies: [
                .product(name: "Apple", package: "apple-publications"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 1952", package: "ietf-rfc-1952"),
                .product(name: "IETF RFC 2104", package: "ietf-rfc-2104"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Version", package: "json"),
                .product(name: "JSON ISO 9945", package: "json"),
                .product(name: "JSON Microsoft Windows 32", package: "json"),
                .product(name: "Path", package: "path"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945", condition: .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux])),
                .product(name: "Microsoft Windows 32 Kernel File", package: "microsoft-windows-32", condition: .when(platforms: [.windows])),
                .product(name: "Version", package: "version"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Time", package: "time"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Apple App Store Connect Token",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .product(name: "IETF RFC 5480", package: "ietf-rfc-5480"),
                .product(name: "IETF RFC 5915", package: "ietf-rfc-5915"),
                .product(name: "IETF RFC 5958", package: "ietf-rfc-5958"),
                .product(name: "IETF RFC 7468", package: "ietf-rfc-7468"),
                .product(name: "IETF RFC 7515", package: "ietf-rfc-7515"),
                .product(name: "IETF RFC 7518", package: "ietf-rfc-7518"),
                .product(name: "ISO 8824-1", package: "iso-8824-1"),
                .product(name: "ISO 8825-1", package: "iso-8825-1"),
                .product(name: "NIST FIPS 186", package: "nist-fips-186"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
            ]
        ),
        .target(
            name: "Apple App Store Connect HTTP Client",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .target(name: "Apple App Store Connect Token"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Path", package: "path"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945", condition: .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux])),
                .product(name: "Microsoft Windows 32 Kernel File", package: "microsoft-windows-32", condition: .when(platforms: [.windows])),
                .product(name: "Version", package: "version"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Apple App Store Connect Release",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .target(name: "Apple App Store Connect Token"),
                .target(name: "Apple App Store Connect HTTP Client"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Release"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Release"])),
                .product(name: "File System", package: "file-system", condition: .when(traits: ["Release"])),
                .product(name: "File System Interface", package: "file-system", condition: .when(traits: ["Release"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Release"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Release"])),
                .product(name: "HTTP Router Interface", package: "http-router", condition: .when(traits: ["Release"])),
                .product(name: "Path", package: "path", condition: .when(traits: ["Release"])),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945", condition: .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux], traits: ["Release"])),
                .product(name: "Microsoft Windows 32 Kernel File", package: "microsoft-windows-32", condition: .when(platforms: [.windows], traits: ["Release"])),
                .product(name: "Plist", package: "plist", condition: .when(traits: ["Release"])),
                .product(name: "Release App", package: "release", condition: .when(traits: ["Release"])),
                .product(name: "Version", package: "version", condition: .when(traits: ["Release"])),
            ]
        ),
        .target(
            name: "Apple App Store Connect Test Support",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .product(name: "HTTP Router Test Support", package: "http-router"),
            ]
        ),
        .testTarget(
            name: "Apple App Store Connect Tests",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .target(name: "Apple App Store Connect Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 1952", package: "ietf-rfc-1952"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "Time", package: "time"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "Apple App Store Connect Token Tests",
            dependencies: [
                .target(name: "Apple App Store Connect Token"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "NIST FIPS 186", package: "nist-fips-186"),
            ]
        ),
        .testTarget(
            name: "Apple App Store Connect HTTP Client Tests",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .target(name: "Apple App Store Connect Token"),
                .target(name: "Apple App Store Connect HTTP Client"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Path", package: "path"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945", condition: .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux])),
                .product(name: "Microsoft Windows 32 Kernel File", package: "microsoft-windows-32", condition: .when(platforms: [.windows])),
                .product(name: "Version", package: "version"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "Apple App Store Connect Release Tests",
            dependencies: [
                .target(name: "Apple App Store Connect"),
                .target(name: "Apple App Store Connect Token"),
                .target(name: "Apple App Store Connect Release"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Release"])),
                .product(name: "File System", package: "file-system", condition: .when(traits: ["Release"])),
                .product(name: "File System Interface", package: "file-system", condition: .when(traits: ["Release"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Release"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Release"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Release"])),
                .product(name: "Path", package: "path", condition: .when(traits: ["Release"])),
                .product(name: "Release App", package: "release", condition: .when(traits: ["Release"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["Release"])),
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
