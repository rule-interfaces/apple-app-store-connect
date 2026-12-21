public import JSON
public import JSON_Macros
import JSON_Version
public import Version

extension Apple.App.Store.Connect.Build {
    @Coded
    @frozen public struct Upload: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `cfBundleShortVersionString`; the coded key is this property's name.
        public var cfBundleShortVersionString: Version.Opaque
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `cfBundleVersion`; the coded key is this property's name.
        public var cfBundleVersion: Version.Opaque
        public var platform: String

        public init(cfBundleShortVersionString: Version.Opaque, cfBundleVersion: Version.Opaque, platform: String) {
            self.cfBundleShortVersionString = cfBundleShortVersionString
            self.cfBundleVersion = cfBundleVersion
            self.platform = platform
        }

        public init(version: Version.Opaque, build: Version.Opaque, platform: Apple.App.Store.Connect.Platform) {
            self.init(cfBundleShortVersionString: version, cfBundleVersion: build, platform: platform.rawValue)
        }
    }
}
