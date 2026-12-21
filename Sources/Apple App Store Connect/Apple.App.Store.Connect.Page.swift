public import Coder
public import JSON

extension Apple.App.Store.Connect {
    @frozen public struct Page: Hashable, Sendable {
        public let json: JSON

        public init(_ json: JSON) {
            self.json = json
        }
    }
}

extension Apple.App.Store.Connect.Page {
    public var items: [JSON] {
        let data = json["data"]
        return data.isNull ? [] : data.array ?? [data]
    }

    public var records: [Apple.App.Store.Connect.Record] {
        get throws(JSON.Error) {
            var records: [Apple.App.Store.Connect.Record] = []
            for item in items { records.append(try Apple.App.Store.Connect.Record(item)) }
            return records
        }
    }

    public var next: Apple.App.Store.Connect.Address? {
        get throws(JSON.Error) {
            let link = json["links"]["next"]
            guard !link.isNull else { return nil }
            guard let address = Apple.App.Store.Connect.Address(next: String(link)) else {
                throw .typeMismatch(expected: "the address of the next page", got: String(link))
            }
            return address
        }
    }
}

extension Apple.App.Store.Connect.Page: JSON.Coded {
    public static var coder: Map<JSON, Self, JSON.Error>.Coder<JSON.Tree> {
        Map.Coder(
            upstream: JSON.Tree(),
            forward: { json throws(JSON.Error) in Self(json) },
            backward: { page throws(JSON.Error) in page.json }
        )
    }
}
