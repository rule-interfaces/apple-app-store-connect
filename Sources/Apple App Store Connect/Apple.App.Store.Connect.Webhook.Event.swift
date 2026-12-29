import IETF_RFC_3339
public import JSON
public import Time

extension Apple.App.Store.Connect.Webhook {
    // UNFROZEN: an App Store Connect record; more of its fields may be read.
    public struct Event: Hashable, Sendable {
        public let resource: Apple.App.Store.Connect.Resource
        public let timestamp: Time.Instant?
        public let instance: Apple.App.Store.Connect.Resource?

        public init(resource: Apple.App.Store.Connect.Resource, timestamp: Time.Instant? = nil, instance: Apple.App.Store.Connect.Resource? = nil) {
            self.resource = resource
            self.timestamp = timestamp
            self.instance = instance
        }
    }
}

extension Apple.App.Store.Connect.Webhook.Event {
    public init(_ json: JSON) throws(JSON.Error) {
        let data = json["data"]
        let subject = data["relationships"]["instance"]["data"]
        self.init(
            resource: try Apple.App.Store.Connect.Resource(json: data),
            timestamp: try Time.Instant(stated: data["attributes"]["timestamp"]),
            instance: subject.isNull ? nil : try Apple.App.Store.Connect.Resource(json: subject)
        )
    }
}

extension Apple.App.Store.Connect.Webhook.Event {
    public init?(_ body: [UInt8], signed signature: Apple.App.Store.Connect.Webhook.Signature, secret: String) throws(JSON.Error) {
        guard signature.verifies(body, secret: secret) else { return nil }
        try self.init(JSON.parse(String(decoding: body, as: UTF8.self)))
    }
}
