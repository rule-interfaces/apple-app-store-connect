public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Analytics.Request {
    @Coded
    @frozen public struct Creation: JSON.Coded, Hashable, Sendable {
        public var data: Apple.App.Store.Connect.Analytics.Request.Creation.Resource

        public init(data: Apple.App.Store.Connect.Analytics.Request.Creation.Resource) {
            self.data = data
        }

        public init(_ access: Apple.App.Store.Connect.Analytics.Request.Access, app: String) {
            self.data = .init(
                type: "analyticsReportRequests",
                attributes: .init(access: access),
                relationships: .init(app: .init(data: .init(type: "apps", id: app)))
            )
        }
    }
}
