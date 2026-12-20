public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build {
    @Coded
    @frozen public struct Upload: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `cfBundleShortVersionString`; the coded key is this property's name.
        public var cfBundleShortVersionString: String
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `cfBundleVersion`; the coded key is this property's name.
        public var cfBundleVersion: String
        public var platform: String

        public init(cfBundleShortVersionString: String, cfBundleVersion: String, platform: String) {
            self.cfBundleShortVersionString = cfBundleShortVersionString
            self.cfBundleVersion = cfBundleVersion
            self.platform = platform
        }

        public init(version: String, build: String, platform: Apple.AppStoreConnect.Platform) {
            self.init(cfBundleShortVersionString: version, cfBundleVersion: build, platform: platform.rawValue)
        }
    }
}

extension Apple.AppStoreConnect.Build.Upload {
    @Coded
    @frozen public struct Creation: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Build.Upload.Creation.Resource

        public init(data: Apple.AppStoreConnect.Build.Upload.Creation.Resource) {
            self.data = data
        }

        public init(_ upload: Apple.AppStoreConnect.Build.Upload, app: String) {
            self.data = .init(
                type: "buildUploads",
                attributes: upload,
                relationships: .init(app: .init(data: .init(type: "apps", id: app)))
            )
        }
    }

    @Coded
    @frozen public struct Created: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Resource

        public init(data: Apple.AppStoreConnect.Resource) {
            self.data = data
        }
    }
}

extension Apple.AppStoreConnect.Build.Upload.Creation {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var attributes: Apple.AppStoreConnect.Build.Upload
        public var relationships: Apple.AppStoreConnect.Build.Upload.Creation.Relationships

        public init(type: String, attributes: Apple.AppStoreConnect.Build.Upload, relationships: Apple.AppStoreConnect.Build.Upload.Creation.Relationships) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }

    @Coded
    @frozen public struct Relationships: JSON.Coded, Hashable, Sendable {
        public var app: Apple.AppStoreConnect.Resource.Link

        public init(app: Apple.AppStoreConnect.Resource.Link) {
            self.app = app
        }
    }
}
