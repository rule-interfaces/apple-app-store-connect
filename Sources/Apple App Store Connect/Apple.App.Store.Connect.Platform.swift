extension Apple.App.Store.Connect {
    @frozen public enum Platform: String, Hashable, Sendable, CaseIterable {
        case iOS = "IOS"
        case macOS = "MAC_OS"
        case tvOS = "TV_OS"
        case visionOS = "VISION_OS"
    }
}

extension Apple.App.Store.Connect.Platform {
    public var uti: String {
        switch self {
        case .macOS: "com.apple.pkg"
        case .iOS, .tvOS, .visionOS: "com.apple.ipa"
        }
    }
}
