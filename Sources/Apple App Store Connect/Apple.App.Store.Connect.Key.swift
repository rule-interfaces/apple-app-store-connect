import IETF_RFC_5480
import IETF_RFC_5915
import IETF_RFC_5958
import IETF_RFC_7468
import ISO_8824
import ISO_8825
public import NIST_FIPS_186_5

extension Apple.App.Store.Connect {
    public struct Key: Sendable {
        public let id: Swift.String

        public let issuer: Swift.String

        let privateKey: NIST.FIPS.`186-5`.ECDSA.P256.PrivateKey

        public init(id: Swift.String, issuer: Swift.String, privateKey: NIST.FIPS.`186-5`.ECDSA.P256.PrivateKey) {
            self.id = id
            self.issuer = issuer
            self.privateKey = privateKey
        }

        public init(id: Swift.String, issuer: Swift.String, pem text: some StringProtocol) throws(Apple.App.Store.Connect.Key.Error) {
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
            if let parameters = inner.parameters, parameters != .secp256r1 { throw .notP256 }
            let key: NIST.FIPS.`186-5`.ECDSA.P256.PrivateKey
            do throws(NIST.FIPS.`186-5`.ECDSA.P256.Error) {
                key = try NIST.FIPS.`186-5`.ECDSA.P256.PrivateKey(rawRepresentation: Self.padded(inner.privateKey))
            } catch {
                throw .invalid
            }
            self.init(id: id, issuer: issuer, privateKey: key)
        }
    }
}

extension Apple.App.Store.Connect.Key {
    static func padded(_ scalar: [UInt8]) -> [UInt8] {
        [UInt8](repeating: 0, count: Swift.max(0, 32 - scalar.count)) + scalar
    }

    func signature(for message: [UInt8]) -> NIST.FIPS.`186-5`.ECDSA.P256.Signature {
        privateKey.signature(for: message)
    }

    public var verifier: NIST.FIPS.`186-5`.ECDSA.P256.PublicKey { privateKey.publicKey }
}

extension Apple.App.Store.Connect.Key: Swift.Equatable {}
extension Apple.App.Store.Connect.Key: Swift.Hashable {}
