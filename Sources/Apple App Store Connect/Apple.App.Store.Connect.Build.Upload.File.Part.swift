public import Cardinal
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
import Product_Macro

extension Apple.App.Store.Connect.Build.Upload.File {
    @Coded
    @Memberwise
    @frozen public struct Part: JSON.Coded, Hashable, Sendable {
        public var method: String
        public var url: IETF.RFC.`3986`.URI
        public var offset: Cardinal
        public var length: Cardinal
        public var requestHeaders: [Apple.App.Store.Connect.Build.Upload.File.Part.Header]
    }
}
