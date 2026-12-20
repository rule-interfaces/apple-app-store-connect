#if HTTPClient
    public import Apple_App_Store_Connect
    public import Byte
    public import HTTP
    public import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110

    extension Apple.App.Store.Connect.Build.Delivery {
        @frozen public enum Failure: Swift.Error, Hashable, Sendable {
            case unknown(bundle: String)

            case api(Apple.App.Store.Connect.Failure)

            case partless

            case part(offset: Int, String)
        }
    }
#endif
