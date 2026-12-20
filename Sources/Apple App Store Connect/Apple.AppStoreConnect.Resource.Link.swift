public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Resource {
    @Coded
    @frozen public struct Link: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Resource

        public init(data: Apple.AppStoreConnect.Resource) {
            self.data = data
        }
    }
}
