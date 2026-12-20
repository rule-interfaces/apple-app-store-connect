public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.File {
    @Coded
    @frozen public struct Creation: JSON.Coded, Hashable, Sendable {
        public var data: Apple.App.Store.Connect.Build.Upload.File.Creation.Resource

        public init(data: Apple.App.Store.Connect.Build.Upload.File.Creation.Resource) {
            self.data = data
        }

        public init(_ file: Apple.App.Store.Connect.Build.Upload.File, upload: String) {
            self.data = .init(
                type: "buildUploadFiles",
                attributes: file,
                relationships: .init(buildUpload: .init(data: .init(type: "buildUploads", id: upload)))
            )
        }
    }
}
