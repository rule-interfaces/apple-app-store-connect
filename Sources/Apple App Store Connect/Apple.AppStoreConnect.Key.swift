import IETF_RFC_5480
import IETF_RFC_5915
import IETF_RFC_5958
import IETF_RFC_7468
import ISO_8824
import ISO_8825
public import NIST_FIPS_186_5

extension Apple.AppStoreConnect {
    /// An App Store Connect API key: the identifier Apple gave it, the issuer of the team and the private key of its `.p8` file.
    public struct Key: Sendable {
        public let id: Swift.String

        public let issuer: Swift.String

        let privateKey: NIST.FIPS.`186`.`5`.ECDSA.P256.PrivateKey

        public init(id: Swift.String, issuer: Swift.String, privateKey: NIST.FIPS.`186`.`5`.ECDSA.P256.PrivateKey) {
            self.id = id
            self.issuer = issuer
            self.privateKey = privateKey
        }

        /// Reads the `.p8` file Apple gives out: a PEM message labelled PRIVATE KEY, holding a PKCS #8 key on the curve P-256.
        public init(id: Swift.String, issuer: Swift.String, pem text: some StringProtocol) throws(Apple.AppStoreConnect.Key.Error) {
            let message: IETF.RFC.`7468`.Message
            do throws(IETF.RFC.`7468`.Error) {
                message = try IETF.RFC.`7468`.Message(ascii: text)
            } catch {
                throw .unreadable
            }
            guard message.label == .privateKey else { throw .unreadable }
            let inner: IETF.RFC.`5915`.ECPrivateKey
            do throws(ISO.`8824`.Error) {
                let wrapped = try IETF.RFC.`5958`.OneAsymmetricKey(derEncoded: message.contents)
                inner = try IETF.RFC.`5915`.ECPrivateKey(derEncoded: wrapped.privateKey)
            } catch {
                throw .unreadable
            }
            guard inner.parameters == nil || inner.parameters == .secp256r1 else { throw .notP256 }
            let key: NIST.FIPS.`186`.`5`.ECDSA.P256.PrivateKey
            do throws(NIST.FIPS.`186`.`5`.ECDSA.P256.Error) {
                key = try NIST.FIPS.`186`.`5`.ECDSA.P256.PrivateKey(rawRepresentation: Self.padded(inner.privateKey))
            } catch {
                throw .invalid
            }
            self.init(id: id, issuer: issuer, privateKey: key)
        }

        static func padded(_ scalar: [UInt8]) -> [UInt8] {
            [UInt8](repeating: 0, count: Swift.max(0, 32 - scalar.count)) + scalar
        }
    }
}

extension Apple.AppStoreConnect.Key {
    func signature(for message: [UInt8]) -> NIST.FIPS.`186`.`5`.ECDSA.P256.Signature {
        privateKey.signature(for: message)
    }

    public var publicKey: NIST.FIPS.`186`.`5`.ECDSA.P256.PublicKey { privateKey.publicKey }
}
