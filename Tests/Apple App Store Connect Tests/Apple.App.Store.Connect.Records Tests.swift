import Apple_App_Store_Connect
import Apple_App_Store_Connect_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_1952
import IETF_RFC_3986
import IETF_RFC_9110
import JSON
import Standard_Library_Extensions_Test_Support
import Synchronization
import Testing
import Time

@Suite(.hang)
struct `Apple.App.Store.Connect.Records Tests` {
    typealias Connect = Apple.App.Store.Connect

    final class Seen: Sendable {
        // SAFETY: the answer is a synchronous step of a @Sendable closure, and the test reads after it.
        let requests = Mutex<[HTTP.Router.Request]>([])

        var all: [HTTP.Router.Request] { requests.withLock { $0 } }
    }

    static func answer(_ code: Int, _ body: String, into seen: Seen = Seen()) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in
            seen.requests.withLock { $0.append(request) }
            return HTTP.Router.Response(status: .init(code), headers: [], content: [Byte](utf8: body))
        }
    }

    @Test
    func `a page is asked at its address and gives its records as Apple wrote them`() async throws {
        let seen = Seen()
        let records = Connect.Records(
            sending: Self.answer(
                200,
                #"{"data":[{"type":"builds","id":"b1","attributes":{"createdDate":"2026-12-01T10:00:00-08:00","size":1.50}}],"links":{"self":"x","next":"https://api.example.com/v1/builds?cursor=a%3D&limit=200"}}"#,
                into: seen
            )
        )

        let page = try await records.page(.builds(app: "1 2"))

        #expect(seen.all.map(\.target.reference) == ["/v1/builds?filter%5Bapp%5D=1%202&limit=200"])
        let record = try #require(try page.records.first)
        #expect(record.resource == .init(type: "builds", id: "b1"))
        #expect(record.created?.seconds == 1_796_148_000)
        #expect(record.json.serialize().contains(#""size":1.50"#))
        #expect(try page.next?.uri.value == "/v1/builds?cursor=a%3D&limit=200")
    }

    @Test
    func `a page holds many, one or no resources`() throws {
        #expect(try Connect.Page(jsonString: #"{"data":{"type":"apps","id":"1"}}"#).records.count == 1)
        #expect(try Connect.Page(jsonString: #"{"data":null}"#).records.isEmpty)
        #expect(try Connect.Page(jsonString: #"{"data":[]}"#).next == nil)
        #expect(throws: JSON.Error.self) { try Connect.Page(jsonString: #"{"data":[{"type":"apps"}]}"#).records }
        #expect(throws: JSON.Error.self) { try Connect.Page(jsonString: #"{"data":[],"links":{"next":"elsewhere"}}"#).next }
    }

    @Test
    func `a report is asked as gzip, and a refusal keeps its status`() async throws {
        let seen = Seen()
        let records = Connect.Records(sending: Self.answer(404, #"{"errors":[{"status":"404","code":"NOT_FOUND","title":"There were no sales for the date specified."}]}"#, into: seen))

        do throws(Connect.Failure) {
            _ = try await records.report(.sales(vendor: "12345", day: "2026-12-19"))
            Issue.record("a refused report was given")
        } catch {
            guard case .refused(_, let status) = error else {
                Issue.record("\(error)")
                return
            }
            #expect(status == .notFound)
        }
        #expect(seen.all.first?.headers[.init(unchecked: "Accept")].first?.text == "application/a-gzip")
        #expect(
            seen.all.first?.target.reference
                == "/v1/salesReports?filter%5Bfrequency%5D=DAILY&filter%5BreportType%5D=SALES&filter%5BreportSubType%5D=SUMMARY&filter%5BvendorNumber%5D=12345&filter%5BreportDate%5D=2026-12-19"
        )
    }

    @Test
    func `an ongoing report request names the app`() async throws {
        let seen = Seen()
        let records = Connect.Records(sending: Self.answer(201, #"{"data":{"type":"analyticsReportRequests","id":"r1"}}"#, into: seen))

        let made = try await records.request(.init(.ongoing, app: "A1"))

        #expect(try made.records.map(\.resource.id) == ["r1"])
        #expect(
            seen.all.first?.content.map { String(decoding: $0, as: UTF8.self) }
                == #"{"data":{"type":"analyticsReportRequests","attributes":{"accessType":"ONGOING"},"relationships":{"app":{"data":{"type":"apps","id":"A1"}}}}}"#
        )
    }

    @Test
    func `a file is asked at the address Apple gave, and a redirect is no file`() async throws {
        let seen = Seen()
        let address = IETF.RFC.`3986`.URI(unchecked: "https://storage.example.com/a.png?signature=x%2By")
        #expect(try await Connect.Files(sending: Self.answer(200, "PNG", into: seen)).file(address).bytes.count == 3)
        #expect(seen.all.first?.target.reference == address.value)
        await #expect(throws: Connect.Failure.self) { try await Connect.Files(sending: Self.answer(302, "")).file(address) }
    }

    @Test
    func `the attributes of the records a sync reads`() throws {
        func record(_ attributes: String) throws -> Connect.Record {
            try Connect.Record(JSON.parse(#"{"type":"t","id":"1","attributes":\#(attributes)}"#))
        }
        let feedback: Connect.Feedback = try record(#"{"comment":"c","screenshots":[{"url":"https://a.example.com/1.png","width":2},{"width":3}]}"#).attributes()
        #expect(feedback.screenshots?.map(\.url?.value) == ["https://a.example.com/1.png", nil])
        #expect(try record(#"{"accessType":"ONGOING"}"#).attributes(Connect.Analytics.Request.self).access == .ongoing)
        #expect(try record(#"{"granularity":"DAILY","processingDate":"2026-10-27"}"#).attributes() == Connect.Analytics.Instance(granularity: "DAILY", day: "2026-10-27"))
        #expect(try Connect.Record(JSON.parse(#"{"type":"t","id":"1"}"#)).attributes() == Connect.Analytics.Report())
    }

    static let archive: [Byte] = [Byte](bitPatterns: [
        0x1F, 0x8B, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0xFF, 0x73, 0x49, 0x2C, 0x49, 0xE5, 0x74, 0xC9, 0x2F, 0xCF, 0xCB, 0xC9, 0x4F, 0x4C, 0x29, 0xE6, 0x02, 0x00, 0xBB, 0x19, 0x37, 0x12, 0x0F,
        0x00, 0x00, 0x00, 0x1F, 0x8B, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0xFF, 0x33, 0x32, 0x30, 0x32, 0xD3, 0x35, 0x34, 0xD0, 0x35, 0x32, 0xE7, 0x34, 0xE0, 0x32, 0x1A, 0xE5, 0x8C, 0x54, 0x0E,
        0x00, 0x78, 0xB9, 0x49, 0x99, 0x08, 0x02, 0x00, 0x00,
    ])

    @Test
    func `a gzip file of two members is read whole, and a cut or changed one is refused`() throws {
        let text = "Date\tDownloads\n" + String(repeating: "2026-10-27\t0\n", count: 40)
        #expect(try Connect.Content(bytes: Self.archive).inflated().map(\.bitPattern) == Array(text.utf8))
        #expect(throws: IETF.RFC.`1952`.Error.truncated) { try Connect.Content(bytes: Self.archive.dropLast()).inflated() }
        #expect(throws: IETF.RFC.`1952`.Error.truncated) { try Connect.Content(bytes: []).inflated() }
        var changed = Self.archive
        changed[changed.endIndex - 1] = Byte(bitPattern: 0xFF)
        #expect(throws: IETF.RFC.`1952`.Error.length) { try Connect.Content(bytes: changed).inflated() }
    }

    @Test
    func `the address of a request a router reads is the one asked`() async throws {
        let seen = Seen()
        _ = try await Connect.Records(sending: Self.answer(200, #"{"data":[]}"#, into: seen)).page(.builds(app: "A1"))
        var request = try #require(seen.all.first)

        #expect(try Connect.Address.Part().parse(&request) == .builds(app: "A1"))
    }

    @Test
    func `each router reads back the call it prints`() throws {
        #expect(try Connect.API.Laws.reads(.apps(.find(bundle: "com.example.app"))))
        #expect(try Connect.Records.Laws.reads(.page(.builds(app: "A1"))))
        #expect(try Connect.Files.Laws.reads(.file(IETF.RFC.`3986`.URI(unchecked: "https://storage.example.com/a.png?signature=x%2By"))))
    }

    @Test
    func `a page written out is the JSON it was read from`() throws {
        let text = #"{"data":[{"type":"apps","id":"1"}]}"#
        #expect(try Connect.Page.serialize(Connect.Page(jsonString: text)).serialize() == text)
    }

    @Test
    func `the bodies of the requests are written as they are read`() throws {
        let report = Connect.Analytics.Request.Creation(.snapshot, app: "A1")
        #expect(try report.json.serialize().contains(#""accessType":"ONE_TIME_SNAPSHOT""#))
        #expect(try Connect.Analytics.Request.Creation(json: report.json) == report)
        let upload =
            #"{"data":{"type":"buildUploads","attributes":{"cfBundleShortVersionString":"1.2","cfBundleVersion":"7","platform":"IOS"},"relationships":{"app":{"data":{"type":"apps","id":"A1"}}}}}"#
        #expect(try Connect.Build.Upload.Creation(jsonString: upload).json.serialize() == upload)
        let file =
            #"{"data":{"type":"buildUploadFiles","attributes":{"assetType":"ASSET","fileName":"Example.ipa","fileSize":5,"uti":"com.apple.ipa"},"relationships":{"buildUpload":{"data":{"type":"buildUploads","id":"U1"}}}}}"#
        #expect(try Connect.Build.Upload.File.Creation(jsonString: file).json.serialize() == file)
        let commit = Connect.Build.Upload.File.Commit(id: "F1")
        #expect(try Connect.Build.Upload.File.Commit(json: commit.json) == commit)
    }

    @Test
    func `a segment gives the address its file is at`() throws {
        let record = try Connect.Record(JSON.parse(#"{"type":"t","id":"1","attributes":{"url":"https://a.example.com/1.gz"}}"#))
        #expect(try record.attributes() == Connect.Analytics.Segment(url: IETF.RFC.`3986`.URI(unchecked: "https://a.example.com/1.gz")))
    }

    @Test
    func `a gzip member that names its file is read past the name`() throws {
        var named = Array(Self.archive)
        named[3] = Byte(bitPattern: 0x08)
        named.insert(contentsOf: [Byte](bitPatterns: [0x61, 0x00]), at: 10)
        #expect(try Connect.Content(bytes: named).inflated() == Connect.Content(bytes: Self.archive).inflated())
    }

    @Test
    func `content is written as a response, and an answer without a body reads as no bytes`() throws {
        var response = HTTP.Router.Response(status: .internalServerError, headers: [], content: nil)
        try Connect.Content.Reply().serialize(Connect.Content(bytes: Self.archive), into: &response)
        #expect(response.status == .ok && response.content == Self.archive)
        var empty = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        #expect(try Connect.Content.Reply().parse(&empty).bytes.isEmpty)
    }

    @Test
    func `a refusal written as a response reads back with its errors`() throws {
        let refused = Connect.Failure.refused(
            try Connect.Error(jsonString: #"{"errors":[{"status":"409","code":"STATE_ERROR","title":"Taken"}]}"#),
            .conflict
        )
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try Connect.Failure.Refusal().serialize(refused, into: &response)
        #expect(response.status == .conflict)
        #expect(response.headers[.contentType].first?.text == "application/json")
        #expect(try Connect.Failure.Refusal().parse(&response) == refused)
        #expect(throws: HTTP.Router.Error.unprintable) { try Connect.Failure.Refusal().serialize(.unreachable, into: &response) }
    }

}
