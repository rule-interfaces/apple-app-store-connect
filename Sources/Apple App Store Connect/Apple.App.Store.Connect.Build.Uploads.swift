public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Apple.App.Store.Connect.Build {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded")
    @frozen public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func create(
                _ creation: Apple.App.Store.Connect.Build.Upload.Creation
            ) async throws(Apple.App.Store.Connect.Failure) -> Apple.App.Store.Connect.Build.Upload.Created
        }
    }
}

extension Apple.App.Store.Connect.Build.Uploads: HTTP.Interface {}

extension Apple.App.Store.Connect.Build.Uploads.Create.Input: JSON.Coded {}
