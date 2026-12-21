public import JSON
public import Time

extension Apple.App.Store.Connect {
    // UNFROZEN: an App Store Connect record; more of its fields may be read.
    public struct Record: Hashable, Sendable {
        public let resource: Apple.App.Store.Connect.Resource
        public let created: Time.Instant?
        public let json: JSON

        public init(_ json: JSON) throws(JSON.Error) {
            self.resource = try Apple.App.Store.Connect.Resource(json: json)
            self.created = try Time.Instant(stated: json["attributes"]["createdDate"])
            self.json = json
        }
    }
}

extension Apple.App.Store.Connect.Record {
    public func attributes<Attributes: JSON.Coded>(_: Attributes.Type = Attributes.self) throws(JSON.Error) -> Attributes {
        let stated = json["attributes"]
        return try Attributes(json: stated.isNull ? JSON.object([]) : stated)
    }
}
