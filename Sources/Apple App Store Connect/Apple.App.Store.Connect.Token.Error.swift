import Byte
public import Cardinal
import IETF_RFC_7519

extension Apple.App.Store.Connect.Token {
    public enum Error: Swift.Error, Hashable, Sendable {
        case lifetime(Cardinal)

        case identifier
    }
}
