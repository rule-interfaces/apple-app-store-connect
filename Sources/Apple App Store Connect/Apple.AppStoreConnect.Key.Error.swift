extension Apple.AppStoreConnect.Key {
    public enum Error: Swift.Error, Hashable, Sendable {
        case unreadable

        case notP256

        case invalid
    }
}
