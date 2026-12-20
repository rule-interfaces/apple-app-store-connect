public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.File.Created {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var id: String
        public var attributes: Apple.App.Store.Connect.Build.Upload.File.Created.Attributes

        public init(type: String, id: String, attributes: Apple.App.Store.Connect.Build.Upload.File.Created.Attributes) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }
    }
}
