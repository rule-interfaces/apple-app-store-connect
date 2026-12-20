public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload {
    @Coded
    @frozen public struct File: JSON.Coded, Hashable, Sendable {
        public var assetType: String
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `fileName`; the coded key is this property's name.
        public var fileName: String
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `fileSize`; the coded key is this property's name.
        public var fileSize: Cardinal
        public var uti: String

        public init(assetType: String, fileName: String, fileSize: Cardinal, uti: String) {
            self.assetType = assetType
            self.fileName = fileName
            self.fileSize = fileSize
            self.uti = uti
        }

        public init(name: String, size: Cardinal, platform: Apple.App.Store.Connect.Platform) {
            self.init(assetType: "ASSET", fileName: name, fileSize: size, uti: platform.uti)
        }
    }
}
