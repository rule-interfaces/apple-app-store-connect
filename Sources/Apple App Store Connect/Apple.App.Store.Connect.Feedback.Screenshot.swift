public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Apple.App.Store.Connect.Feedback {
    @Coded(nulls: .omitted)
    @frozen public struct Screenshot: JSON.Coded, Hashable, Sendable {
        public var url: IETF.RFC.`3986`.URI?

        public init(url: IETF.RFC.`3986`.URI? = nil) {
            self.url = url
        }
    }
}
