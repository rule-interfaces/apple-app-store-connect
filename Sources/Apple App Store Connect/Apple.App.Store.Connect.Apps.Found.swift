public import JSON
import JSON_Macros

extension Apple.App.Store.Connect.Apps {
    @Coded
    @frozen public struct Found: JSON.Coded, Hashable, Sendable {
        public var data: [Apple.App.Store.Connect.Resource]

        public init(data: [Apple.App.Store.Connect.Resource]) {
            self.data = data
        }
    }
}
