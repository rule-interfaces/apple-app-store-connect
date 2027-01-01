#if HTTPClient
    import Apple_App_Store_Connect
    import Apple_App_Store_Connect_Token
    import Apple_App_Store_Connect_HTTP_Client
    import Byte
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    #if os(Windows)
        import Microsoft_Windows_32_Kernel_File
    #else
        import ISO_9945_Kernel_File
    #endif
    import Path
    import Synchronization
    import Standard_Library_Extensions_Test_Support
    import Testing
    import Version

    @Suite(.hang)
    struct `Apple.App.Store.Connect.Build.Delivery Tests` {
        typealias Request = IETF.RFC.`9110`.Message.Request<[Byte]>

        final class Seen: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let requests = Mutex<[Request]>([])

            var all: [Request] { requests.withLock { $0 } }
        }

        static let file = #"""
            {"data":{"type":"buildUploadFiles","id":"F1","attributes":{"fileName":"Example.ipa","uploadOperations":[\#
            {"method":"PUT","url":"https://storage.example.com/a?part=1","offset":0,"length":3,"partNumber":1,"requestHeaders":[{"name":"Content-Type","value":"application/octet-stream"}]},\#
            {"method":"PUT","url":"https://storage.example.com/a?part=2","offset":3,"length":2,"partNumber":2,"requestHeaders":[]}]},"links":{"self":"x"}}}
            """#

        static func apple(
            apps: Swift.String = #"{"data":[{"type":"apps","id":"A1","attributes":{"bundleId":"com.example.app"}}],"links":{"self":"x"}}"#,
            storage: Int = 200,
            file: Swift.String = Self.file,
            into seen: Seen
        ) -> HTTP.Client {
            HTTP.Client { request throws(HTTP.Client.Error) in
                seen.requests.withLock { $0.append(request) }
                let reference = request.target.reference ?? ""
                let (code, body): (Int, Swift.String) =
                    if reference.hasPrefix("https://storage.example.com") {
                        (storage, "")
                    } else if reference.contains("/v1/apps") {
                        (200, apps)
                    } else if reference.hasSuffix("/v1/buildUploads") {
                        (201, #"{"data":{"type":"buildUploads","id":"U1","attributes":{"cfBundleVersion":"7"}}}"#)
                    } else if reference.hasSuffix("/v1/buildUploadFiles") || reference.hasSuffix("/v1/buildUploadFiles/F1") {
                        (request.method == .post ? 201 : 200, file)
                    } else {
                        (404, #"{"errors":[{"status":"404","code":"NOT_FOUND","title":"Not found"}]}"#)
                    }
                return IETF.RFC.`9110`.Message.Response(status: .init(code), headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
        }

        static func delivery(over client: HTTP.Client) throws -> Apple.App.Store.Connect.Build.Delivery {
            let key = try Apple.App.Store.Connect.Key(id: "ABC123", issuer: "issuer-1", privateKey: .init(rawRepresentation: [UInt8](repeating: 1, count: 32)))
            return try Apple.App.Store.Connect.Build.Delivery(token: try Apple.App.Store.Connect.Token(key, issued: 1_800_000_000), over: client)
        }

        static let package = Apple.App.Store.Connect.Build.Delivery.Package(
            bytes: [1, 2, 3, 4, 5].map(Byte.init(bitPattern:)),
            name: Path.Component(unchecked: "Example.ipa"),
            bundle: "com.example.app",
            version: Version.Opaque("1.2"),
            build: Version.Opaque("7"),
            platform: .iOS
        )

        static func text(_ request: Request) -> Swift.String {
            Swift.String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `a transport that fails leaves App Store Connect unreachable, and a refusal without errors says so`() async throws {
            let dead = HTTP.Client { _ throws(HTTP.Client.Error) in throw .malformed }
            await #expect(throws: Apple.App.Store.Connect.Build.Delivery.Failure.api(.unreachable)) {
                try await Self.delivery(over: dead).deliver(Self.package)
            }
            #expect(
                Apple.App.Store.Connect.Build.Delivery.Failure.api(.refused(nil, .internalServerError)).description
                    == "Apple refused the request with 500: no reason given"
            )
        }

        @Test
        func `a package is delivered: app, upload, file, each part, commit`() async throws {
            let seen = Seen()

            let upload = try await Self.delivery(over: Self.apple(into: seen)).deliver(Self.package)

            #expect(upload == "U1")
            let requests = seen.all
            #expect(requests.map(\.method) == [.get, .post, .post, .put, .put, .patch])
            #expect(requests[0].target.reference == "https://api.appstoreconnect.apple.com/v1/apps?filter%5BbundleId%5D=com.example.app")
            #expect(requests[0].headers[.authorization].first?.text.hasPrefix("Bearer ey") == true)
            #expect(
                Self.text(requests[1])
                    == #"{"data":{"type":"buildUploads","attributes":{"cfBundleShortVersionString":"1.2","cfBundleVersion":"7","platform":"IOS"},"relationships":{"app":{"data":{"type":"apps","id":"A1"}}}}}"#
            )
            #expect(
                Self.text(requests[2])
                    == #"{"data":{"type":"buildUploadFiles","attributes":{"assetType":"ASSET","fileName":"Example.ipa","fileSize":5,"uti":"com.apple.ipa"},"relationships":{"buildUpload":{"data":{"type":"buildUploads","id":"U1"}}}}}"#
            )
            #expect(requests[3].target.reference == "https://storage.example.com/a?part=1")
            #expect(requests[3].content == [1, 2, 3].map(Byte.init(bitPattern:)))
            #expect(requests[3].headers[.authorization].isEmpty)
            #expect(requests[3].headers[.contentType].first?.text == "application/octet-stream")
            #expect(requests[4].content == [4, 5].map(Byte.init(bitPattern:)))
            #expect(requests[5].target.reference == "https://api.appstoreconnect.apple.com/v1/buildUploadFiles/F1")
            #expect(Self.text(requests[5]) == #"{"data":{"type":"buildUploadFiles","id":"F1","attributes":{"uploaded":true}}}"#)
        }

        @Test
        func `a bundle the team has no app for is not uploaded`() async throws {
            let seen = Seen()

            await #expect(throws: Apple.App.Store.Connect.Build.Delivery.Failure.unknown(bundle: "com.example.app")) {
                try await Self.delivery(over: Self.apple(apps: #"{"data":[]}"#, into: seen)).deliver(Self.package)
            }
            #expect(seen.all.count == 1)
        }

        @Test
        func `a part the storage refuses stops the delivery before the commit`() async throws {
            let seen = Seen()

            await #expect(throws: Apple.App.Store.Connect.Build.Delivery.Failure.part(offset: 0, "the storage answered 403")) {
                try await Self.delivery(over: Self.apple(storage: 403, into: seen)).deliver(Self.package)
            }
            #expect(!seen.all.contains { $0.method == .patch })
        }

        @Test
        func `a part whose end no number can hold lies outside the file`() async throws {
            let seen = Seen()
            let file = Self.file.replacing(#""offset":0,"length":3"#, with: #""offset":18446744073709551615,"length":3"#)

            await #expect(
                throws: Apple.App.Store.Connect.Build.Delivery.Failure.part(offset: 18_446_744_073_709_551_615, "the part lies outside the file's 5 bytes")
            ) {
                try await Self.delivery(over: Self.apple(file: file, into: seen)).deliver(Self.package)
            }
            #expect(!seen.all.contains { $0.method == .put })
        }

        @Test
        func `a refusal of the API keeps Apple's errors`() async throws {
            let client = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(
                    status: .init(401),
                    headers: [],
                    content: #"{"errors":[{"status":"401","code":"NOT_AUTHORIZED","title":"Authentication credentials are missing or invalid.","detail":"Provide a properly configured token."}]}"#
                        .utf8.map(Byte.init(bitPattern:))
                )
            }

            await #expect(
                throws: Apple.App.Store.Connect.Build.Delivery.Failure.api(
                    .refused(
                        .init(errors: [
                            .init(
                                status: "401",
                                code: "NOT_AUTHORIZED",
                                title: "Authentication credentials are missing or invalid.",
                                detail: "Provide a properly configured token."
                            )
                        ]),
                        .init(401)
                    )
                )
            ) {
                try await Self.delivery(over: client).deliver(Self.package)
            }
        }
    }
#endif
