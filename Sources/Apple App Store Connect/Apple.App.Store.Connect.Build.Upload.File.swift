public import Cardinal
public import JSON
public import JSON_Macros
public import Path

#if os(Windows)
    public import Microsoft_Windows_32_Kernel_File
    import JSON_Microsoft_Windows_32
#else
    public import ISO_9945_Kernel_File
    import JSON_ISO_9945
#endif

extension Apple.App.Store.Connect.Build.Upload {
    @Coded
    @frozen public struct File: JSON.Coded, Hashable, Sendable {
        public var assetType: Swift.String
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `fileName`; the coded key is this property's name.
        public var fileName: Path.Component
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `fileSize`; the coded key is this property's name.
        public var fileSize: Cardinal
        public var uti: Swift.String

        public init(assetType: Swift.String, fileName: Path.Component, fileSize: Cardinal, uti: Swift.String) {
            self.assetType = assetType
            self.fileName = fileName
            self.fileSize = fileSize
            self.uti = uti
        }

        public init(name: Path.Component, size: Cardinal, platform: Apple.App.Store.Connect.Platform) {
            self.init(assetType: "ASSET", fileName: name, fileSize: size, uti: platform.uti)
        }
    }
}
