public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Apple.AppStoreConnect {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded")
    @frozen public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func find(bundle: String) async throws(Apple.AppStoreConnect.Failure) -> Apple.AppStoreConnect.Apps.Found
        }
    }
}

extension Apple.AppStoreConnect.Apps: HTTP.Interface {}

extension Apple.AppStoreConnect.Apps.Find.Input: JSON.Coded {}

extension Apple.AppStoreConnect.Apps {
    @Coded
    @frozen public struct Found: JSON.Coded, Hashable, Sendable {
        public var data: [Apple.AppStoreConnect.Resource]

        public init(data: [Apple.AppStoreConnect.Resource]) {
            self.data = data
        }
    }
}
