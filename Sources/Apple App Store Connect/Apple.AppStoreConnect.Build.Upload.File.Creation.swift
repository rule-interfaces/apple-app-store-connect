public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload.File {
    @Coded
    @frozen public struct Creation: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Build.Upload.File.Creation.Resource

        public init(data: Apple.AppStoreConnect.Build.Upload.File.Creation.Resource) {
            self.data = data
        }

        public init(_ file: Apple.AppStoreConnect.Build.Upload.File, upload: String) {
            self.data = .init(
                type: "buildUploadFiles",
                attributes: file,
                relationships: .init(buildUpload: .init(data: .init(type: "buildUploads", id: upload)))
            )
        }
    }
}
