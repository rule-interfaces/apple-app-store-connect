public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload {
    @Coded
    @frozen public struct Created: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Resource

        public init(data: Apple.AppStoreConnect.Resource) {
            self.data = data
        }
    }
}
