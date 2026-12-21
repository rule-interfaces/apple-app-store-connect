import Coder_Macros
public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Analytics {
    @Coded(nulls: .omitted)
    @frozen public struct Request: JSON.Coded, Hashable, Sendable {
        @Named("accessType") public var access: Apple.App.Store.Connect.Analytics.Request.Access?

        public init(access: Apple.App.Store.Connect.Analytics.Request.Access? = nil) {
            self.access = access
        }
    }
}
