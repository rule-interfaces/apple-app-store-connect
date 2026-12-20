public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build {
    @Coded
    @frozen public struct Upload: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `cfBundleShortVersionString`; the coded key is this property's name.
        public var cfBundleShortVersionString: String
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `cfBundleVersion`; the coded key is this property's name.
        public var cfBundleVersion: String
        public var platform: String

        public init(cfBundleShortVersionString: String, cfBundleVersion: String, platform: String) {
            self.cfBundleShortVersionString = cfBundleShortVersionString
            self.cfBundleVersion = cfBundleVersion
            self.platform = platform
        }

        public init(version: String, build: String, platform: Apple.AppStoreConnect.Platform) {
            self.init(cfBundleShortVersionString: version, cfBundleVersion: build, platform: platform.rawValue)
        }
    }
}
