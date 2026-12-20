public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Resource {
    @Coded
    @frozen public struct Link: JSON.Coded, Hashable, Sendable {
        public var data: Apple.App.Store.Connect.Resource

        public init(data: Apple.App.Store.Connect.Resource) {
            self.data = data
        }
    }
}
