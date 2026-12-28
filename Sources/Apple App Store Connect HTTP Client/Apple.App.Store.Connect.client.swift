#if HTTPClient
    public import Apple_App_Store_Connect
    public import Apple_App_Store_Connect_Token
    public import Cardinal
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_9110

    extension Apple.App.Store.Connect {
        public static func client(
            key: Apple.App.Store.Connect.Key,
            now: @escaping @Sendable () -> Cardinal,
            over client: HTTP.Client
        ) -> HTTP.Client {
            client
                .origin(origin)
                .prepared { request throws(HTTP.Client.Error) in
                    let field: IETF.RFC.`9110`.Field
                    do {
                        let token = try Apple.App.Store.Connect.Token(key, issued: now())
                        field = IETF.RFC.`9110`.Field(name: .authorization, value: try .init("Bearer " + token.description))
                    } catch {
                        throw .malformed
                    }
                    var request = request
                    request.headers.remove(.authorization)
                    request.headers.append(field)
                    return request
                }
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
        }
    }
#endif
