public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.Creation {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var attributes: Apple.App.Store.Connect.Build.Upload
        public var relationships: Apple.App.Store.Connect.Build.Upload.Creation.Relationships

        public init(type: String, attributes: Apple.App.Store.Connect.Build.Upload, relationships: Apple.App.Store.Connect.Build.Upload.Creation.Relationships) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}
