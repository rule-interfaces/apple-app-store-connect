public import Byte

extension Apple.App.Store.Connect {
    @frozen public struct Content: Hashable, Sendable {
        public let bytes: [Byte]

        public init(bytes: [Byte]) {
            self.bytes = bytes
        }
    }
}
