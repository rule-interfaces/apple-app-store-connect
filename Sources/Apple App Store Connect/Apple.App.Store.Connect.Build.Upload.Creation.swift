public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload {
    @Coded
    @frozen public struct Creation: JSON.Coded, Hashable, Sendable {
        public var data: Apple.App.Store.Connect.Build.Upload.Creation.Resource

        public init(data: Apple.App.Store.Connect.Build.Upload.Creation.Resource) {
            self.data = data
        }

        public init(_ upload: Apple.App.Store.Connect.Build.Upload, app: String) {
            self.data = .init(
                type: "buildUploads",
                attributes: upload,
                relationships: .init(app: .init(data: .init(type: "apps", id: app)))
            )
        }
    }
}
