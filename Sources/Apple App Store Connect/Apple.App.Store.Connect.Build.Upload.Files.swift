public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded")
    @frozen public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func create(
                _ creation: Apple.App.Store.Connect.Build.Upload.File.Creation
            ) async throws(Apple.App.Store.Connect.Failure) -> Apple.App.Store.Connect.Build.Upload.File.Created

            func commit(
                id: String,
                _ commit: Apple.App.Store.Connect.Build.Upload.File.Commit
            ) async throws(Apple.App.Store.Connect.Failure) -> Apple.App.Store.Connect.Build.Upload.File.Created
        }
    }
}

extension Apple.App.Store.Connect.Build.Upload.Files: HTTP.Interface {}

extension Apple.App.Store.Connect.Build.Upload.Files.Create.Input: JSON.Coded {}

extension Apple.App.Store.Connect.Build.Upload.Files.Commit.Input: JSON.Coded {}
