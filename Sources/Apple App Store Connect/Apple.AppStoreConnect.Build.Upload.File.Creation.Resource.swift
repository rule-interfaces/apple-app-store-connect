public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.File.Creation {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var attributes: Apple.AppStoreConnect.Build.Upload.File
        public var relationships: Apple.AppStoreConnect.Build.Upload.File.Creation.Relationships

        public init(
            type: String,
            attributes: Apple.AppStoreConnect.Build.Upload.File,
            relationships: Apple.AppStoreConnect.Build.Upload.File.Creation.Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}
