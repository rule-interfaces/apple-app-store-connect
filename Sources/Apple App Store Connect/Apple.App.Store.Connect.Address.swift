public import IETF_RFC_3986

extension Apple.App.Store.Connect {
    @frozen public struct Address: Hashable, Sendable {
        public let uri: IETF.RFC.`3986`.URI
    }
}

extension Apple.App.Store.Connect.Address {
    public init?(next link: String) {
        do throws(IETF.RFC.`3986`.Error) {
            guard let reference = try IETF.RFC.`3986`.URI(link).pathAndQuery, reference.hasPrefix("/v") else { return nil }
            self.init(uri: try IETF.RFC.`3986`.URI(reference))
        } catch {
            return nil
        }
    }

    init(_ path: [String], _ query: [(name: String, value: String)] = []) {
        let fields = query.map { Self.escaped($0.name) + "=" + Self.escaped($0.value) }.joined(separator: "&")
        self.init(uri: IETF.RFC.`3986`.URI(unchecked: "/v1/" + path.map(Self.escaped).joined(separator: "/") + (fields.isEmpty ? "" : "?" + fields)))
    }

    static func escaped(_ text: String) -> String {
        let digits = Array("0123456789ABCDEF".utf8)
        var bytes: [UInt8] = []
        for byte in text.utf8 {
            switch byte {
            case UInt8(ascii: "a")...UInt8(ascii: "z"), UInt8(ascii: "A")...UInt8(ascii: "Z"), UInt8(ascii: "0")...UInt8(ascii: "9"),
                UInt8(ascii: "-"), UInt8(ascii: "."), UInt8(ascii: "_"), UInt8(ascii: "~"):
                bytes.append(byte)

            default:
                bytes += [UInt8(ascii: "%"), digits[Int(byte >> 4)], digits[Int(byte & 0x0F)]]
            }
        }
        return String(decoding: bytes, as: UTF8.self)
    }
}
