public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Apple.App.Store.Connect {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func report(_ address: Apple.App.Store.Connect.Address) async throws(Apple.App.Store.Connect.Failure) -> Apple.App.Store.Connect.Content

            func page(_ address: Apple.App.Store.Connect.Address) async throws(Apple.App.Store.Connect.Failure) -> Apple.App.Store.Connect.Page

            func request(
                _ creation: Apple.App.Store.Connect.Analytics.Request.Creation
            ) async throws(Apple.App.Store.Connect.Failure) -> Apple.App.Store.Connect.Page
        }
    }
}

extension Apple.App.Store.Connect.Records: HTTP.Interface {}
