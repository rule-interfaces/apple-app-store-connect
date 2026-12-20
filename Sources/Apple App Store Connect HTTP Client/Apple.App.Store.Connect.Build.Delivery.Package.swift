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
        public struct Package: Sendable {
            public let bytes: [Byte]
            public let name: String
            public let bundle: String
            public let version: String
            public let build: String
            public let platform: Apple.App.Store.Connect.Platform

            public init(bytes: [Byte], name: String, bundle: String, version: String, build: String, platform: Apple.App.Store.Connect.Platform) {
                self.bytes = bytes
                self.name = name
                self.bundle = bundle
                self.version = version
                self.build = build
                self.platform = platform
            }
        }
    }
#endif
