public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.Creation {
    @Coded
    @frozen public struct Relationships: JSON.Coded, Hashable, Sendable {
        public var app: Apple.App.Store.Connect.Resource.Link

        public init(app: Apple.App.Store.Connect.Resource.Link) {
            self.app = app
        }
    }
}
