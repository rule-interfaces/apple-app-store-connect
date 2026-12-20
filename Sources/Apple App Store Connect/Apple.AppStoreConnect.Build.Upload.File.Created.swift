public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.File {
    @Coded
    @frozen public struct Created: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Build.Upload.File.Created.Resource

        public init(data: Apple.AppStoreConnect.Build.Upload.File.Created.Resource) {
            self.data = data
        }
    }
}
