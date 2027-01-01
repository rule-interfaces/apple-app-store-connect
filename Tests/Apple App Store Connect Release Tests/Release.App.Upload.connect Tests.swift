#if Release
    import Apple_App_Store_Connect
    import Apple_App_Store_Connect_Token
    import Apple_App_Store_Connect_Release
    import Byte
    import File_System
    import File_System_Interface
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Path
    import Release_App
    import Synchronization
    import Standard_Library_Extensions_Test_Support
    import Testing

    @Suite(.hang)
    struct `Release.App.Upload.connect Tests` {
        typealias Request = IETF.RFC.`9110`.Message.Request<[Byte]>

        final class Seen: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let requests = Mutex<[Request]>([])

            var all: [Request] { requests.withLock { $0 } }
        }

        static let info = #"""
            <?xml version="1.0" encoding="UTF-8"?>
            <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
            <plist version="1.0">
            <dict>
                <key>ApplicationProperties</key>
                <dict>
                    <key>CFBundleIdentifier</key>
                    <string>com.example.app</string>
                    <key>CFBundleShortVersionString</key>
                    <string>1.2</string>
                    <key>CFBundleVersion</key>
                    <string>7</string>
                </dict>
                <key>Name</key>
                <string>Example</string>
            </dict>
            </plist>
            """#

        static let file = #"""
            {"data":{"type":"buildUploadFiles","id":"F1","attributes":{"fileName":"Example.ipa","uploadOperations":[\#
            {"method":"PUT","url":"https://storage.example.com/a?part=1","offset":0,"length":5,"partNumber":1,"requestHeaders":[]}]},"links":{"self":"x"}}}
            """#

        static func apple(into seen: Seen) -> HTTP.Client {
            HTTP.Client { request throws(HTTP.Client.Error) in
                seen.requests.withLock { $0.append(request) }
                let reference = request.target.reference ?? ""
                let (code, body): (Int, Swift.String) =
                    if reference.hasPrefix("https://storage.example.com") {
                        (200, "")
                    } else if reference.contains("/v1/apps") {
                        (200, #"{"data":[{"type":"apps","id":"A1","attributes":{"bundleId":"com.example.app"}}],"links":{"self":"x"}}"#)
                    } else if reference.hasSuffix("/v1/buildUploads") {
                        (201, #"{"data":{"type":"buildUploads","id":"U1","attributes":{"cfBundleVersion":"7"}}}"#)
                    } else if reference.contains("/v1/buildUploadFiles") {
                        (request.method == .post ? 201 : 200, Self.file)
                    } else {
                        (404, #"{"errors":[{"status":"404","code":"NOT_FOUND","title":"Not found"}]}"#)
                    }
                return IETF.RFC.`9110`.Message.Response(status: .init(code), headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
        }

        static func contract(over network: HTTP.Client) throws -> Release.App.Upload {
            let key = try Apple.App.Store.Connect.Key(id: "ABC123", issuer: "issuer-1", privateKey: .init(rawRepresentation: [UInt8](repeating: 1, count: 32)))
            return .connect(key: key, now: { 1_800_000_000 }, network: network, reading: .system)
        }

        static func archive(in folder: Path::Path) -> Path::Path {
            folder / ("Example-iOS.xcarchive" as Path::Path)
        }

        static func clear(_ folder: Path::Path) {
            do {
                try File.System.Writing.system.delete(at: folder, contents: .deleted)
            } catch {}
        }

        static func prepare(_ folder: Path::Path, exports: [Swift.String]) throws {
            Self.clear(folder)
            try File.System.Writing.system.write(
                Self.info.utf8.map(Byte.init(bitPattern:)),
                to: Self.archive(in: folder) / ("Info.plist" as Path::Path),
                intermediates: .created,
                options: .init()
            )
            for name in exports {
                try File.System.Writing.system.write(
                    [1, 2, 3, 4, 5].map(Byte.init(bitPattern:)),
                    to: try Release.App.path("\(folder.string)/export-iOS/\(name)"),
                    intermediates: .created,
                    options: .init()
                )
            }
        }

        @Test
        func `the exported package is delivered with the archive's bundle, version and build`() async throws {
            let folder: Path::Path = "/tmp/apple-app-store-connect-release-test-delivered"
            try Self.prepare(folder, exports: ["Example.ipa", "DistributionSummary.plist"])
            defer { Self.clear(folder) }
            let seen = Seen()
            let contract = try Self.contract(over: Self.apple(into: seen))

            #expect(contract.ready() == nil)
            try await contract.send(Self.archive(in: folder), for: .iOS)

            let requests = seen.all
            #expect(requests.map(\.method) == [.get, .post, .post, .put, .patch])
            #expect(requests[0].target.reference == "https://api.appstoreconnect.apple.com/v1/apps?filter%5BbundleId%5D=com.example.app")
            #expect(requests[0].headers[.authorization].first?.text.hasPrefix("Bearer ey") == true)
            let upload = Swift.String(decoding: (requests[1].content ?? []).map(\.bitPattern), as: UTF8.self)
            #expect(upload.contains(#""cfBundleShortVersionString":"1.2","cfBundleVersion":"7","platform":"IOS""#))
            let file = Swift.String(decoding: (requests[2].content ?? []).map(\.bitPattern), as: UTF8.self)
            #expect(file.contains(#""fileName":"Example.ipa","fileSize":5"#))
            #expect(requests[3].content == [1, 2, 3, 4, 5].map(Byte.init(bitPattern:)))
            #expect(requests[3].headers[.authorization].isEmpty)
            #expect(requests[4].headers[.authorization].first?.text.hasPrefix("Bearer ey") == true)
        }

        @Test
        func `an archive with no exported package is not uploaded`() async throws {
            let folder: Path::Path = "/tmp/apple-app-store-connect-release-test-unexported"
            try Self.prepare(folder, exports: [])
            defer { Self.clear(folder) }
            let seen = Seen()

            await #expect(throws: Release.App.Failure.self) {
                try await Self.contract(over: Self.apple(into: seen)).send(Self.archive(in: folder), for: .iOS)
            }
            #expect(seen.all.isEmpty)
        }
    }
#endif
