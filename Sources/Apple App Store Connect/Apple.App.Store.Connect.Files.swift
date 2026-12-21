public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_3986
public import Interface

extension Apple.App.Store.Connect {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func file(_ address: IETF.RFC.`3986`.URI) async throws(Apple.App.Store.Connect.Failure) -> Apple.App.Store.Connect.Content
        }
    }
}

extension Apple.App.Store.Connect.Files: HTTP.Interface {}
