public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.File.Part {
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
