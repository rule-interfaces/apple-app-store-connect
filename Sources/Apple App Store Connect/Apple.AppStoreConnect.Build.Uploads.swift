public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Apple.AppStoreConnect.Build {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded")
    @frozen public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func create(
                _ creation: Apple.AppStoreConnect.Build.Upload.Creation
            ) async throws(Apple.AppStoreConnect.Failure) -> Apple.AppStoreConnect.Build.Upload.Created
        }
    }
}

extension Apple.AppStoreConnect.Build.Uploads: HTTP.Interface {}

extension Apple.AppStoreConnect.Build.Uploads.Create.Input: JSON.Coded {}
