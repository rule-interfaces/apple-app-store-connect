public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.Creation {
    @Coded
    @frozen public struct Relationships: JSON.Coded, Hashable, Sendable {
        public var app: Apple.AppStoreConnect.Resource.Link

        public init(app: Apple.AppStoreConnect.Resource.Link) {
            self.app = app
        }
    }
}
