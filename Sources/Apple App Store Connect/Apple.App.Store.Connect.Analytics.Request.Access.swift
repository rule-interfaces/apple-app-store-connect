public import JSON

extension Apple.App.Store.Connect.Analytics.Request {
    @frozen public struct Access: RawRepresentable, JSON.Coded, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Apple.App.Store.Connect.Analytics.Request.Access {
    public static var ongoing: Self { Self(rawValue: "ONGOING") }

    public static var snapshot: Self { Self(rawValue: "ONE_TIME_SNAPSHOT") }
}
