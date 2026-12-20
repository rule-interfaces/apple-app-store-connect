public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.File {
    @Coded
    @frozen public struct Part: JSON.Coded, Hashable, Sendable {
        public var method: String
        public var url: String
        public var offset: Int
        public var length: Int
        public var requestHeaders: [Apple.App.Store.Connect.Build.Upload.File.Part.Header]

        public init(method: String, url: String, offset: Int, length: Int, requestHeaders: [Apple.App.Store.Connect.Build.Upload.File.Part.Header]) {
            self.method = method
            self.url = url
            self.offset = offset
            self.length = length
            self.requestHeaders = requestHeaders
        }
    }
}
