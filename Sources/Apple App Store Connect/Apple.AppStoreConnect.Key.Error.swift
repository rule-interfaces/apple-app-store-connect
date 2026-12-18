extension Apple.AppStoreConnect.Key {
    public enum Error: Swift.Error, Hashable, Sendable {
        /// The text is not a PEM message labelled PRIVATE KEY that holds a PKCS #8 elliptic curve key.
        case unreadable

        /// The key is on another curve than P-256, the only one App Store Connect accepts.
        case notP256

        /// The key's number is not a valid P-256 private key.
        case invalid
    }
}
