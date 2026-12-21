#if HTTPClient
    public import Apple_App_Store_Connect
    public import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110

    extension Apple.App.Store.Connect.Build.Delivery {
        @frozen public enum Failure: Swift.Error, Hashable, Sendable {
            case unknown(bundle: String)

            case api(Apple.App.Store.Connect.Failure)

            case partless

            case part(offset: Cardinal, String)
        }
    }

    extension Apple.App.Store.Connect.Build.Delivery.Failure: CustomStringConvertible {
        public var description: String {
            switch self {
            case .unknown(let bundle):
                "the team has no app with the bundle identifier \(bundle)"

            case .api(.refused(let error, let status)):
                "Apple refused the request with \(status.code): " + (error.map(\.description) ?? "no reason given")

            case .api(.unreachable):
                "App Store Connect could not be reached"

            case .api(.unreadable):
                "App Store Connect gave an answer that does not read"

            case .partless:
                "Apple named no part to upload"

            case .part(let offset, let reason):
                "the part at byte \(offset) was not taken: \(reason)"
            }
        }
    }
#endif
