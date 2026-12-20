public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Build.Upload.File.Created {
    @Coded(nulls: .omitted)
    @frozen public struct Attributes: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `uploadOperations`; the coded key is this property's name.
        public var uploadOperations: [Apple.App.Store.Connect.Build.Upload.File.Part]?

        public init(uploadOperations: [Apple.App.Store.Connect.Build.Upload.File.Part]? = nil) {
            self.uploadOperations = uploadOperations
        }
    }
}
