public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var id: String

        public init(type: String, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Apple.AppStoreConnect.Resource {
    @Coded
    @frozen public struct Link: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Resource

        public init(data: Apple.AppStoreConnect.Resource) {
            self.data = data
        }
    }
}
