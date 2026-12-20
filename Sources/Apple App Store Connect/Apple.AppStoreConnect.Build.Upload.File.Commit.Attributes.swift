public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.File.Commit {
    @Coded
    @frozen public struct Attributes: JSON.Coded, Hashable, Sendable {
        public var uploaded: Bool

        public init(uploaded: Bool) {
            self.uploaded = uploaded
        }
    }
}
