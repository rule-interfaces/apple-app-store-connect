#if HTTPClient
    public import Apple_App_Store_Connect
    public import Apple_App_Store_Connect_Token
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110

    extension Apple.App.Store.Connect {
        public static var origin: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://api.appstoreconnect.apple.com") }

        public static func client(token: Apple.App.Store.Connect.Token, over client: HTTP.Client) throws(Apple.App.Store.Connect.Token.Error) -> HTTP.Client {
            do {
                return
                    try client
                    .origin(origin)
                    .bearer(IETF.RFC.`6750`.Bearer(token: token.description))
                    .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
            } catch {
                throw .identifier
            }
        }
    }
#endif
