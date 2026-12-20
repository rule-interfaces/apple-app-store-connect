public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.File {
    @Coded
    @frozen public struct Created: JSON.Coded, Hashable, Sendable {
        public var data: Apple.App.Store.Connect.Build.Upload.File.Created.Resource

        public init(data: Apple.App.Store.Connect.Build.Upload.File.Created.Resource) {
            self.data = data
        }
    }
}
