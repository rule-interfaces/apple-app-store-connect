#if Token
    public import Apple_App_Store_Connect
    import Byte
    public import Cardinal
    import IETF_RFC_7515
    import IETF_RFC_7518

    extension Apple.App.Store.Connect {
        public struct Token: Sendable, Hashable, CustomStringConvertible {
            public let description: Swift.String

            public init(
                _ key: Apple.App.Store.Connect.Key,
                issued: Cardinal,
                lifetime: Cardinal = Apple.App.Store.Connect.Token.lifetime
            ) throws(Apple.App.Store.Connect.Token.Error) {
                guard lifetime >= 1, lifetime <= Self.lifetime else { throw .lifetime(lifetime) }
                guard Self.plain(key.id), Self.plain(key.issuer) else { throw .identifier }
                let expiry: Cardinal
                do throws(Cardinal.Error) { expiry = try issued.add.exact(lifetime) } catch { throw .issued(issued) }
                let payload = Array(
                    #"{"iss":"\#(key.issuer)","iat":\#(issued),"exp":\#(expiry),"aud":"appstoreconnect-v1"}"#.utf8
                ).map(Byte.init(bitPattern:))
                let signer = IETF.RFC.`7518`.Signer(key.privateKey)
                let header: IETF.RFC.`7515`.Header
                do throws(IETF.RFC.`7515`.Error) {
                    header = try IETF.RFC.`7515`.Header(algorithm: signer.algorithm.description, identifier: key.id, type: "JWT")
                } catch {
                    throw .identifier
                }
                do throws(IETF.RFC.`7518`.Error) {
                    self.description = try IETF.RFC.`7515`.JWS(header: header, payload: payload).signed(by: signer).description
                } catch {
                    throw .identifier
                }
            }
        }
    }

    extension Apple.App.Store.Connect.Token {
        public static let lifetime: Cardinal = 1200

        static func plain(_ text: Swift.String) -> Swift.Bool {
            !text.isEmpty && text.utf8.allSatisfy { ($0 >= 0x30 && $0 <= 0x39) || ($0 >= 0x41 && $0 <= 0x5A) || ($0 >= 0x61 && $0 <= 0x7A) || $0 == 0x2D }
        }
    }
#endif
