public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded")
    @frozen public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func create(
                _ creation: Apple.AppStoreConnect.Build.Upload.File.Creation
            ) async throws(Apple.AppStoreConnect.Failure) -> Apple.AppStoreConnect.Build.Upload.File.Created

            func commit(
                id: String,
                _ commit: Apple.AppStoreConnect.Build.Upload.File.Commit
            ) async throws(Apple.AppStoreConnect.Failure) -> Apple.AppStoreConnect.Build.Upload.File.Created
        }
    }
}

extension Apple.AppStoreConnect.Build.Upload.Files: HTTP.Interface {}

extension Apple.AppStoreConnect.Build.Upload.Files.Create.Input: JSON.Coded {}

extension Apple.AppStoreConnect.Build.Upload.Files.Commit.Input: JSON.Coded {}
