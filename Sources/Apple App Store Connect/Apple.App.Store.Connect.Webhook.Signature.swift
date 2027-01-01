import Byte
import IETF_RFC_2104
import IETF_RFC_4648
public import IETF_RFC_9110

extension Apple.App.Store.Connect.Webhook {
    @frozen public struct Signature: Hashable, Sendable {
        let code: [UInt8]

        public init(of body: [UInt8], secret: String) {
            self.code = IETF.RFC.`2104`.HMAC(.sha256).code(for: body, key: Array(secret.utf8))
        }
    }
}

extension Apple.App.Store.Connect.Webhook.Signature {
    static let prefix = "hmacsha256="

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-Apple-Signature") }

    public func verifies(_ body: [UInt8], secret: String) -> Bool {
        guard !secret.isEmpty else { return false }
        let expected = Self(of: body, secret: secret).code
        guard code.count == expected.count else { return false }
        return zip(code, expected).reduce(into: UInt8(0)) { $0 |= $1.0 ^ $1.1 } == 0
    }
}

extension Apple.App.Store.Connect.Webhook.Signature: LosslessStringConvertible {
    public init?(_ description: String) {
        guard description.hasPrefix(Self.prefix) else { return nil }
        let digits = description.dropFirst(Self.prefix.count)
        guard digits.utf8.count == 64, let code = IETF.RFC.`4648`.Base16.decode(digits) else { return nil }
        self.code = code.map(\.underlying)
    }

    public var description: String {
        Self.prefix + code.map(Byte.init(bitPattern:)).hex.encoded(case: .lower)
    }
}
