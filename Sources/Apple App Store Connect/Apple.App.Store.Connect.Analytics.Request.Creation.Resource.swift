public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Analytics.Request.Creation {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var attributes: Apple.App.Store.Connect.Analytics.Request
        public var relationships: Apple.App.Store.Connect.Build.Upload.Creation.Relationships

        public init(type: String, attributes: Apple.App.Store.Connect.Analytics.Request, relationships: Apple.App.Store.Connect.Build.Upload.Creation.Relationships) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}
