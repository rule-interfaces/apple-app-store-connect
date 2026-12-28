#if HTTPClient
    public import Apple_App_Store_Connect
    public import Apple_App_Store_Connect_Token
    import Byte
    public import HTTP
    public import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110

    extension Apple.App.Store.Connect.Build {
        public struct Delivery: Sendable {
            public let api: Apple.App.Store.Connect.API

            public let network: HTTP.Client

            public init(api: Apple.App.Store.Connect.API, network: HTTP.Client) {
                self.api = api
                self.network = network
            }

            public init(token: Apple.App.Store.Connect.Token, over network: HTTP.Client) throws(Apple.App.Store.Connect.Token.Error) {
                self.init(api: Apple.App.Store.Connect.API(over: try Apple.App.Store.Connect.client(token: token, over: network)), network: network)
            }
        }
    }

    extension Apple.App.Store.Connect.Build.Delivery {
        @discardableResult
        public func deliver(_ package: Package) async throws(Failure) -> String {
            let found = try await asked { () async throws(Apple.App.Store.Connect.Failure) in try await api.apps.find(bundle: package.bundle) }
            guard let app = found.data.first else { throw .unknown(bundle: package.bundle) }
            let upload = try await asked { () async throws(Apple.App.Store.Connect.Failure) in
                try await api.uploads.create(.init(.init(version: package.version, build: package.build, platform: package.platform), app: app.id))
            }
            let file = try await asked { () async throws(Apple.App.Store.Connect.Failure) in
                try await api.files.create(.init(.init(name: package.name, size: Cardinal(UInt(package.bytes.count)), platform: package.platform), upload: upload.data.id))
            }
            guard let parts = file.data.attributes.uploadOperations, !parts.isEmpty else { throw .partless }
            for part in parts {
                try await send(part, of: package.bytes)
            }
            _ = try await asked { () async throws(Apple.App.Store.Connect.Failure) in try await api.files.commit(id: file.data.id, .init(id: file.data.id)) }
            return upload.data.id
        }

        func asked<Answer>(_ step: () async throws(Apple.App.Store.Connect.Failure) -> Answer) async throws(Failure) -> Answer {
            do throws(Apple.App.Store.Connect.Failure) {
                return try await step()
            } catch {
                throw .api(error)
            }
        }

        func send(_ part: Apple.App.Store.Connect.Build.Upload.File.Part, of bytes: [Byte]) async throws(Failure) {
            let end: Cardinal
            do throws(Cardinal.Error) { end = try part.offset.add.exact(part.length) } catch {
                throw .part(offset: part.offset, "the part lies outside the file's \(bytes.count) bytes")
            }
            guard end <= Cardinal(UInt(bytes.count)) else {
                throw .part(offset: part.offset, "the part lies outside the file's \(bytes.count) bytes")
            }
            let headers: [IETF.RFC.`9110`.Field]
            do {
                headers = try part.requestHeaders.map { header throws(IETF.RFC.`9110`.Field.Error) in try .init(name: header.name, value: header.value) }
            } catch {
                throw .part(offset: part.offset, "the part's headers do not read")
            }
            guard let method = IETF.RFC.`9110`.Method(rawValue: part.method) else {
                throw .part(offset: part.offset, "the part's method is not a token")
            }
            let request = IETF.RFC.`9110`.Message.Request<[Byte]>(
                method: method,
                target: .resource(part.url),
                headers: IETF.RFC.`9110`.Message.Headers(headers),
                content: Array(bytes[Int(bitPattern: part.offset)..<Int(bitPattern: end)])
            )
            let response: IETF.RFC.`9110`.Message.Response<[Byte]>
            do throws(HTTP.Client.Error) {
                response = try await network.send(request)
            } catch {
                throw .part(offset: part.offset, "\(error)")
            }
            guard response.status.isSuccessful else {
                throw .part(offset: part.offset, "the storage answered \(response.status.code)")
            }
        }
    }
#endif
