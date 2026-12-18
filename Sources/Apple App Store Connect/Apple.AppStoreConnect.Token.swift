import Byte
import IETF_RFC_7519

extension Apple.AppStoreConnect {
    /// The bearer token every request to the App Store Connect API carries: an ES256 JSON Web Token that lives at most 20 minutes.
    public struct Token: Sendable, Hashable, CustomStringConvertible {
        public let description: Swift.String

        /// The longest life Apple allows a token.
        public static let lifetime: Swift.Int = 20 * 60

        /// Signs a token that Apple accepts from `issued` for `lifetime` seconds (at most 20 minutes).
        public init(
            _ key: Apple.AppStoreConnect.Key,
            issued: Swift.Int,
            lifetime: Swift.Int = Apple.AppStoreConnect.Token.lifetime
        ) throws(Apple.AppStoreConnect.Token.Error) {
            guard (1...Self.lifetime).contains(lifetime) else { throw .lifetime(lifetime) }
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

        static func plain(_ text: Swift.String) -> Swift.Bool {
            !text.isEmpty && text.utf8.allSatisfy { ($0 >= 0x30 && $0 <= 0x39) || ($0 >= 0x41 && $0 <= 0x5A) || ($0 >= 0x61 && $0 <= 0x7A) || $0 == 0x2D }
        }
    }
}

extension Apple.AppStoreConnect.Token {
    public enum Error: Swift.Error, Hashable, Sendable {
        /// A token lives from one second to 20 minutes.
        case lifetime(Swift.Int)

        /// The key's identifier or issuer holds a character that Apple's identifiers do not have.
        case identifier
    }
}
