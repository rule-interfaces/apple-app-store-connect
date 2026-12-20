public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.Creation {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var attributes: Apple.AppStoreConnect.Build.Upload
        public var relationships: Apple.AppStoreConnect.Build.Upload.Creation.Relationships

        public init(type: String, attributes: Apple.AppStoreConnect.Build.Upload, relationships: Apple.AppStoreConnect.Build.Upload.Creation.Relationships) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}
