public import JSON
import JSON_Macros

extension Apple.AppStoreConnect.Apps {
    @Coded
    @frozen public struct Found: JSON.Coded, Hashable, Sendable {
        public var data: [Apple.AppStoreConnect.Resource]

        public init(data: [Apple.AppStoreConnect.Resource]) {
            self.data = data
        }
    }
}
