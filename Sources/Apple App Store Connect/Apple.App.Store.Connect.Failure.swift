public import IETF_RFC_9110

extension Apple.App.Store.Connect {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Apple.App.Store.Connect.Error?, IETF.RFC.`9110`.Status)

        case unreachable

        case unreadable
    }
}
