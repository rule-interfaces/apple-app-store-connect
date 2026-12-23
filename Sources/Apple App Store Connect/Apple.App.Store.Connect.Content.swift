public import Byte
public import IETF_RFC_1952

extension Apple.App.Store.Connect {
    @frozen public struct Content: Hashable, Sendable {
        public let bytes: [Byte]

        public init(bytes: [Byte]) {
            self.bytes = bytes
        }
    }
}

extension Apple.App.Store.Connect.Content {
    public func inflated() throws(IETF.RFC.`1952`.Error) -> [Byte] {
        try IETF.RFC.`1952`.decompress(bytes)
    }
}
