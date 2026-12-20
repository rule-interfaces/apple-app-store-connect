import Byte
import IETF_RFC_7519

extension Apple.App.Store.Connect.Token {
    public enum Error: Swift.Error, Hashable, Sendable {
        case lifetime(Swift.Int)

        case identifier
    }
}
