import Apple_App_Store_Connect
import HTTP
import IETF_RFC_9110
import JSON
import Testing
import Time

@Suite
struct `Apple.App.Store.Connect.Webhook Tests` {
    static let secret = "This is my secret"

    static let body = Array("Hello, World!".utf8)

    static let header = "hmacsha256=7f062172b01cb00b53ca068614674a3d982a34062a0f5d37687d5e3377e54657"

    @Test
    func `the signature of Apple's own example verifies`() throws {
        let signature = try #require(Apple.App.Store.Connect.Webhook.Signature(Self.header))
        #expect(signature.verifies(Self.body, secret: Self.secret))
        #expect(!signature.verifies(Self.body + [0x20], secret: Self.secret))
        #expect(!signature.verifies(Self.body, secret: "another"))
        #expect(Apple.App.Store.Connect.Webhook.Signature(of: Self.body, secret: Self.secret).description == Self.header)
    }

    @Test
    func `an empty secret verifies nothing, its own signature included`() {
        #expect(!Apple.App.Store.Connect.Webhook.Signature(of: Self.body, secret: "").verifies(Self.body, secret: ""))
    }

    @Test(arguments: ["", "hmacsha256=", "hmacsha256=00", "sha256=7f062172b01cb00b53ca068614674a3d982a34062a0f5d37687d5e3377e54657", "hmacsha256=" + String(repeating: "g", count: 64)])
    func `a header that is no signature is not read`(header: String) {
        #expect(Apple.App.Store.Connect.Webhook.Signature(header) == nil)
    }

    @Test
    func `an event names its type, its moment and the resource it is about`() throws {
        let event = try Apple.App.Store.Connect.Webhook.Event(
            JSON.parse(
                #"""
                {"data":{"type":"appStoreVersionAppVersionStateUpdated","id":"7c813492-9516-4c79-903e-224effdd57ac","version":1,\#
                "attributes":{"newValue":"READY_FOR_REVIEW","oldValue":"PREPARE_FOR_SUBMISSION","timestamp":"2025-04-16T05:00:52.745Z"},\#
                "relationships":{"instance":{"data":{"type":"appStoreVersions","id":"ad7e6298-2570-4ca6-b3cc-f81788e40bdc"}}}}}
                """#
            )
        )
        #expect(event.resource == .init(type: "appStoreVersionAppVersionStateUpdated", id: "7c813492-9516-4c79-903e-224effdd57ac"))
        #expect(event.timestamp?.seconds == 1_744_779_652)
        #expect(event.instance == .init(type: "appStoreVersions", id: "ad7e6298-2570-4ca6-b3cc-f81788e40bdc"))
    }

    @Test
    func `an event is read from a delivery only where its signature verifies`() throws {
        let body = Array(#"{"data":{"type":"webhookPings","id":"1"}}"#.utf8)
        let signature = Apple.App.Store.Connect.Webhook.Signature(of: body, secret: Self.secret)
        let event = try Apple.App.Store.Connect.Webhook.Event(body, signed: signature, secret: Self.secret)
        #expect(event?.resource == .init(type: "webhookPings", id: "1"))
        #expect(try Apple.App.Store.Connect.Webhook.Event(body, signed: signature, secret: "another") == nil)
    }

    @Test
    func `a payload without a type and an id is no event`() throws {
        let json = try JSON.parse(#"{"data":{"type":"webhookPings"}}"#)
        #expect(throws: JSON.Error.self) { try Apple.App.Store.Connect.Webhook.Event(json) }
    }

    @Test
    func `the signature is found under the header name Apple sends`() throws {
        let headers: IETF.RFC.`9110`.Message.Headers = [HTTP.Field(name: .init(unchecked: "x-apple-signature"), value: .init(unchecked: Self.header))]
        let text = try #require(headers[Apple.App.Store.Connect.Webhook.Signature.field].first?.text)
        #expect(try #require(Apple.App.Store.Connect.Webhook.Signature(text)).verifies(Self.body, secret: Self.secret))
    }

}
