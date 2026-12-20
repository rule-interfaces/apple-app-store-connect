public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.File {
    @Coded
    @frozen public struct Part: JSON.Coded, Hashable, Sendable {
        public var method: String
        public var url: String
        public var offset: Cardinal
        public var length: Cardinal
        public var requestHeaders: [Apple.App.Store.Connect.Build.Upload.File.Part.Header]

        public init(method: String, url: String, offset: Cardinal, length: Cardinal, requestHeaders: [Apple.App.Store.Connect.Build.Upload.File.Part.Header]) {
            self.method = method
            self.url = url
            self.offset = offset
            self.length = length
            self.requestHeaders = requestHeaders
        }
    }
}
