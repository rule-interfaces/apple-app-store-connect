#if HTTPClient
    public import Apple_App_Store_Connect
    public import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    public import Version

    extension Apple.App.Store.Connect.Build.Delivery {
        public struct Package: Sendable {
            public let bytes: [Byte]
            public let name: String
            public let bundle: String
            public let version: Version.Opaque
            public let build: Version.Opaque
            public let platform: Apple.App.Store.Connect.Platform

            public init(bytes: [Byte], name: String, bundle: String, version: Version.Opaque, build: Version.Opaque, platform: Apple.App.Store.Connect.Platform) {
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
