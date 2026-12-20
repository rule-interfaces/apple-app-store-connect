public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.File {
    @Coded
    @frozen public struct Commit: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Build.Upload.File.Commit.Resource

        public init(data: Apple.AppStoreConnect.Build.Upload.File.Commit.Resource) {
            self.data = data
        }

        public init(file: String) {
            self.data = .init(type: "buildUploadFiles", id: file, attributes: .init(uploaded: true))
        }
    }
}
