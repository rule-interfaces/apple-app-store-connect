public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.File.Creation {
    @Coded
    @frozen public struct Relationships: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `buildUpload`; the coded key is this property's name.
        public var buildUpload: Apple.AppStoreConnect.Resource.Link

        public init(buildUpload: Apple.AppStoreConnect.Resource.Link) {
            self.buildUpload = buildUpload
        }
    }
}
