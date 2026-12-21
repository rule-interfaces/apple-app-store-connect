import IETF_RFC_2104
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
        let digits = description.utf8.dropFirst(Self.prefix.utf8.count).map(Self.value)
        guard digits.count == 64 else { return nil }
        var code: [UInt8] = []
        for index in stride(from: 0, to: digits.count, by: 2) {
            guard let high = digits[index], let low = digits[index + 1] else { return nil }
            code.append(high << 4 | low)
        }
        self.code = code
    }

    public var description: String {
        Self.prefix + String(decoding: code.flatMap { [Self.digit($0 >> 4), Self.digit($0 & 0x0F)] }, as: UTF8.self)
    }

    private static func digit(_ value: UInt8) -> UInt8 {
        value < 10 ? UInt8(ascii: "0") + value : UInt8(ascii: "a") + value - 10
    }

    private static func value(_ digit: UInt8) -> UInt8? {
        switch digit {
        case UInt8(ascii: "0")...UInt8(ascii: "9"): digit - UInt8(ascii: "0")
        case UInt8(ascii: "a")...UInt8(ascii: "f"): digit - UInt8(ascii: "a") + 10
        case UInt8(ascii: "A")...UInt8(ascii: "F"): digit - UInt8(ascii: "A") + 10
        default: nil
        }
    }
}
