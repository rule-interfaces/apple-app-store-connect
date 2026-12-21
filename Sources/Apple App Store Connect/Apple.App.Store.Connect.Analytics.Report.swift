public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Analytics {
    @Coded(nulls: .omitted)
    @frozen public struct Report: JSON.Coded, Hashable, Sendable {
        public var name: String?
        public var category: String?

        public init(name: String? = nil, category: String? = nil) {
            self.name = name
            self.category = category
        }
    }
}
