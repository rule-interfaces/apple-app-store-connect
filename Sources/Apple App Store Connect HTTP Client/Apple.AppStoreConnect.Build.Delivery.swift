#if HTTPClient
    public import Apple_App_Store_Connect
    public import Byte
    public import HTTP
    public import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110

    extension Apple.AppStoreConnect.Build {
        public struct Delivery: Sendable {
            public let api: Apple.AppStoreConnect.API

            public let network: HTTP.Client

            public init(api: Apple.AppStoreConnect.API, network: HTTP.Client) {
                self.api = api
                self.network = network
            }

            public init(token: Apple.AppStoreConnect.Token, over network: HTTP.Client) throws(Apple.AppStoreConnect.Token.Error) {
                self.init(api: Apple.AppStoreConnect.API(over: try Apple.AppStoreConnect.client(token: token, over: network)), network: network)
            }
        }
    }

    extension Apple.AppStoreConnect.Build.Delivery {
        public struct Package: Sendable {
            public let bytes: [Byte]
            public let name: String
            public let bundle: String
            public let version: String
            public let build: String
            public let platform: Apple.AppStoreConnect.Platform

            public init(bytes: [Byte], name: String, bundle: String, version: String, build: String, platform: Apple.AppStoreConnect.Platform) {
                self.bytes = bytes
                self.name = name
                self.bundle = bundle
                self.version = version
                self.build = build
                self.platform = platform
            }
        }

        @frozen public enum Failure: Swift.Error, Hashable, Sendable {
            case unknown(bundle: String)

            case api(Apple.AppStoreConnect.Failure)

            case partless

            case part(offset: Int, String)
        }
    }

    extension Apple.AppStoreConnect.Build.Delivery {
        @discardableResult
        public func deliver(_ package: Package) async throws(Failure) -> String {
            let found = try await asked { () async throws(Apple.AppStoreConnect.Failure) in try await api.apps.find(bundle: package.bundle) }
            guard let app = found.data.first else { throw .unknown(bundle: package.bundle) }
            let upload = try await asked { () async throws(Apple.AppStoreConnect.Failure) in
                try await api.uploads.create(.init(.init(version: package.version, build: package.build, platform: package.platform), app: app.id))
            }
            let file = try await asked { () async throws(Apple.AppStoreConnect.Failure) in
                try await api.files.create(.init(.init(name: package.name, size: package.bytes.count, platform: package.platform), upload: upload.data.id))
            }
            guard let parts = file.data.attributes.uploadOperations, !parts.isEmpty else { throw .partless }
            for part in parts {
                try await send(part, of: package.bytes)
            }
            _ = try await asked { () async throws(Apple.AppStoreConnect.Failure) in try await api.files.commit(id: file.data.id, .init(file: file.data.id)) }
            return upload.data.id
        }

        func asked<Answer>(_ step: () async throws(Apple.AppStoreConnect.Failure) -> Answer) async throws(Failure) -> Answer {
            do throws(Apple.AppStoreConnect.Failure) {
                return try await step()
            } catch {
                throw .api(error)
            }
        }

        func send(_ part: Apple.AppStoreConnect.Build.Upload.File.Part, of bytes: [Byte]) async throws(Failure) {
            guard part.offset >= 0, part.length >= 0, part.offset + part.length <= bytes.count else {
                throw .part(offset: part.offset, "the part lies outside the file's \(bytes.count) bytes")
            }
            let address: IETF.RFC.`3986`.URI
            let headers: [IETF.RFC.`9110`.Field]
            do {
                address = try IETF.RFC.`3986`.URI(part.url)
                headers = try part.requestHeaders.map { header throws(IETF.RFC.`9110`.Field.Error) in try .init(name: header.name, value: header.value) }
            } catch {
                throw .part(offset: part.offset, "the part's address or headers do not read")
            }
            let request = IETF.RFC.`9110`.Message.Request<[Byte]>(
                method: IETF.RFC.`9110`.Method(rawValue: part.method),
                target: .resource(address),
                headers: IETF.RFC.`9110`.Message.Headers(headers),
                content: Array(bytes[part.offset..<(part.offset + part.length)])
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
