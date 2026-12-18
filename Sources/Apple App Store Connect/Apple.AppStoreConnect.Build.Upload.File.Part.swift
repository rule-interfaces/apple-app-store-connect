public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.File {
    @Coded
    @frozen public struct Part: JSON.Coded, Hashable, Sendable {
        public var method: String
        public var url: String
        public var offset: Int
        public var length: Int
        public var requestHeaders: [Apple.AppStoreConnect.Build.Upload.File.Part.Header]

        public init(method: String, url: String, offset: Int, length: Int, requestHeaders: [Apple.AppStoreConnect.Build.Upload.File.Part.Header]) {
            self.method = method
            self.url = url
            self.offset = offset
            self.length = length
            self.requestHeaders = requestHeaders
        }
    }
}

extension Apple.AppStoreConnect.Build.Upload.File.Part {
    @Coded
    @frozen public struct Header: JSON.Coded, Hashable, Sendable {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}
