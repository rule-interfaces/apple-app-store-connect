public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Apple.App.Store.Connect {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var apps: Apple.App.Store.Connect.Apps { get }
            var uploads: Apple.App.Store.Connect.Build.Uploads { get }
            var files: Apple.App.Store.Connect.Build.Upload.Files { get }
        }
    }
}

extension Apple.App.Store.Connect.API: HTTP.Interface {}
