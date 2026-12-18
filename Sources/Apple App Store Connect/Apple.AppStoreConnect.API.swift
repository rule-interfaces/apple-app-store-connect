public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Apple.AppStoreConnect {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var apps: Apple.AppStoreConnect.Apps { get }
            var uploads: Apple.AppStoreConnect.Build.Uploads { get }
            var files: Apple.AppStoreConnect.Build.Upload.Files { get }
        }
    }
}

extension Apple.AppStoreConnect.API: HTTP.Interface {}
