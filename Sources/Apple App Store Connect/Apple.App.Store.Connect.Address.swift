public import IETF_RFC_3986

extension Apple.App.Store.Connect {
    @frozen public struct Address: Hashable, Sendable {
        public let uri: IETF.RFC.`3986`.URI
    }
}

extension Apple.App.Store.Connect.Address {
    public init?(next link: IETF.RFC.`3986`.URI) {
        guard let reference = link.pathAndQuery, reference.hasPrefix("/v") else { return nil }
        do throws(IETF.RFC.`3986`.Error) {
            self.init(uri: try IETF.RFC.`3986`.URI(reference))
        } catch {
            return nil
        }
    }

    init(_ segments: [String], _ query: [(name: String, value: String)] = []) {
        let fields = query.map { Self.escaped($0.name) + "=" + Self.escaped($0.value) }.joined(separator: "&")
        self.init(uri: IETF.RFC.`3986`.URI(unchecked: "/v1/" + segments.map(Self.escaped).joined(separator: "/") + (fields.isEmpty ? "" : "?" + fields)))
    }

    static func escaped(_ text: String) -> String {
        let digits = Array("0123456789ABCDEF".utf8)
        var bytes: [UInt8] = []
        for byte in text.utf8 {
            switch byte {
            case UInt8(ascii: "a")...UInt8(ascii: "z"), UInt8(ascii: "A")...UInt8(ascii: "Z"), UInt8(ascii: "0")...UInt8(ascii: "9"),
                UInt8(ascii: "-"), UInt8(ascii: "."), UInt8(ascii: "_"), UInt8(ascii: "~"):
                bytes.append(byte)

            default:
                bytes += [UInt8(ascii: "%"), digits[Int(byte >> 4)], digits[Int(byte & 0x0F)]]
            }
        }
        return String(decoding: bytes, as: UTF8.self)
    }
}

extension Apple.App.Store.Connect.Address {
    public static func app(_ app: String, _ part: App) -> Self {
        Self(["apps", app] + (part == .app ? [] : [part.rawValue]), part.query)
    }

    public static func testers(app: String) -> Self {
        Self(["betaTesters"], [("filter[apps]", app), ("limit", "200")])
    }

    public static func builds(app: String) -> Self {
        Self(["builds"], [("filter[app]", app), ("limit", "200")])
    }

    public static func log(crash: String) -> Self {
        Self(["betaFeedbackCrashSubmissions", crash, "crashLog"])
    }
}

extension Apple.App.Store.Connect.Address {
    public static func usages(testersOf app: String) -> Self {
        Self(["apps", app, "metrics", "betaTesterUsages"], [("groupBy", "betaTesters"), ("limit", "200")])
    }

    public static func usages(build: String) -> Self {
        Self(["builds", build, "metrics", "betaBuildUsages"])
    }

    public static func usages(linkOf group: String) -> Self {
        Self(["betaGroups", group, "metrics", "publicLinkUsages"])
    }
}

extension Apple.App.Store.Connect.Address {
    public static func sales(vendor: String, day: String) -> Self {
        Self(
            ["salesReports"],
            [
                ("filter[frequency]", "DAILY"), ("filter[reportType]", "SALES"), ("filter[reportSubType]", "SUMMARY"),
                ("filter[vendorNumber]", vendor), ("filter[reportDate]", day),
            ]
        )
    }

    public static func finance(vendor: String, month: String) -> Self {
        Self(
            ["financeReports"],
            [("filter[regionCode]", "ZZ"), ("filter[reportType]", "FINANCIAL"), ("filter[vendorNumber]", vendor), ("filter[reportDate]", month)]
        )
    }
}

extension Apple.App.Store.Connect.Address {
    public static func reports(request: String) -> Self {
        Self(["analyticsReportRequests", request, "reports"], [("limit", "200")])
    }

    public static func instances(report: String) -> Self {
        Self(["analyticsReports", report, "instances"], [("limit", "200")])
    }

    public static func segments(instance: String) -> Self {
        Self(["analyticsReportInstances", instance, "segments"], [("limit", "200")])
    }
}
