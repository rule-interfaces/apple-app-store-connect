public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Error {
    @Coded(nulls: .omitted)
    @frozen public struct Entry: JSON.Coded, Hashable, Sendable {
        public var status: String
        public var code: String
        public var title: String
        public var detail: String?

        public init(status: String, code: String, title: String, detail: String? = nil) {
            self.status = status
            self.code = code
            self.title = title
            self.detail = detail
        }
    }
}
