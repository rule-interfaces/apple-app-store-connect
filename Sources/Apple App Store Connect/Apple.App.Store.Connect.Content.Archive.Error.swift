extension Apple.App.Store.Connect.Content.Archive {
    @frozen public enum Error: Swift.Error, Hashable, Sendable {
        case malformed
        case corrupted
    }
}
