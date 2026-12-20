public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Apple.App.Store.Connect {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded")
    @frozen public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func find(bundle: String) async throws(Apple.App.Store.Connect.Failure) -> Apple.App.Store.Connect.Apps.Found
        }
    }
}

extension Apple.App.Store.Connect.Apps: HTTP.Interface {}

extension Apple.App.Store.Connect.Apps.Find.Input: JSON.Coded {}
