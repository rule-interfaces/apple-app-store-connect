#if Token
    import Foundation
    import IETF_RFC_4648
    import NIST_FIPS_186
    import Testing

    import Apple_App_Store_Connect_Token

    @Suite
    struct `Apple.App.Store.Connect.Token Tests` {
        static let pem = """
            -----BEGIN PRIVATE KEY-----
            MIGHAgEAMBMGByqGSM49AgEGCCqGSM49AwEHBG0wawIBAQQgv2W5sjo0Fm7z5UOo
            VThE68YMHZZMz0BLHwiQqDlBdj+hRANCAARTHOD4U92DUsB592+GDPn42AvU6tML
            Tf+FUDudGk6FLaBncKK0WPxoVG0JV/oGjU9NrVz0iP8wC1H4aCJvVxI1
            -----END PRIVATE KEY-----
            """

        static func key() throws -> Apple.App.Store.Connect.Key {
            try Apple.App.Store.Connect.Key(id: "ABC123DEFG", issuer: "69a6de70-03db-47e3-e053-5b8c7c11a4d1", pem: pem)
        }

        @Test
        func `a token has the header and claims Apple asks and a signature its key verifies`() throws {
            let key = try Self.key()
            let token = try Apple.App.Store.Connect.Token(key, issued: 1_800_000_000)
            let parts = token.description.split(separator: ".").map(String.init)
            #expect(parts.count == 3)
            let header = try #require(Self.decode(parts[0]))
            let payload = try #require(Self.decode(parts[1]))
            #expect(header == #"{"typ":"JWT","alg":"ES256","kid":"ABC123DEFG"}"#)
            #expect(payload == #"{"iss":"69a6de70-03db-47e3-e053-5b8c7c11a4d1","iat":1800000000,"exp":1800001200,"aud":"appstoreconnect-v1"}"#)
            let signature = try NIST.FIPS.`186`.ECDSA.P256.Signature(rawRepresentation: Self.bytes(parts[2]))
            #expect(key.verifier.isValidSignature(signature, for: Array((parts[0] + "." + parts[1]).utf8)))
        }

        @Test
        func `a token lives at most twenty minutes`() throws {
            let key = try Self.key()
            #expect(throws: Apple.App.Store.Connect.Token.Error.lifetime(1201)) {
                try Apple.App.Store.Connect.Token(key, issued: 1, lifetime: 1201)
            }
        }

        @Test
        func `a token whose end no number can hold is not made`() throws {
            let key = try Self.key()
            #expect(throws: Apple.App.Store.Connect.Token.Error.issued(18_446_744_073_709_551_615)) {
                try Apple.App.Store.Connect.Token(key, issued: 18_446_744_073_709_551_615)
            }
        }

        @Test
        func `text that is no private key is unreadable`() {
            #expect(throws: Apple.App.Store.Connect.Key.Error.unreadable) {
                try Apple.App.Store.Connect.Key(id: "A", issuer: "B", pem: "not a key")
            }
        }

        static func bytes(_ text: String) -> [UInt8] {
            var base = text.replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
            while base.count % 4 != 0 { base += "=" }
            return [UInt8](Data(base64Encoded: base) ?? Data())
        }

        static func decode(_ text: String) -> String? {
            String(bytes: bytes(text), encoding: .utf8)
        }
    }
#endif
