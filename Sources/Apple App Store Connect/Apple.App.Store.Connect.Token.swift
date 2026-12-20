import Byte
public import Cardinal
import IETF_RFC_7519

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
            let header = Array(#"{"alg":"ES256","kid":"\#(key.id)","typ":"JWT"}"#.utf8).map(Byte.init(bitPattern:))
            let payload = Array(
                #"{"iss":"\#(key.issuer)","iat":\#(issued),"exp":\#(issued + lifetime),"aud":"appstoreconnect-v1"}"#.utf8
            ).map(Byte.init(bitPattern:))
            let unsigned: IETF.RFC.`7519`.JWT
            do throws(IETF.RFC.`7519`.JWT.Error) {
                unsigned = try IETF.RFC.`7519`.JWT(header: header, payload: payload, signature: [])
            } catch {
                throw .identifier
            }
            let signature = key.signature(for: unsigned.signingInput.map(\.bitPattern))
            do throws(IETF.RFC.`7519`.JWT.Error) {
                let signed = try IETF.RFC.`7519`.JWT(header: header, payload: payload, signature: signature.rawRepresentation.map(Byte.init(bitPattern:)))
                self.description = Swift.String(describing: signed)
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
