public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect.Build.Upload {
    @Coded
    @frozen public struct File: JSON.Coded, Hashable, Sendable {
        public var assetType: String
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `fileName`; the coded key is this property's name.
        public var fileName: String
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `fileSize`; the coded key is this property's name.
        public var fileSize: Int
        public var uti: String

        public init(assetType: String, fileName: String, fileSize: Int, uti: String) {
            self.assetType = assetType
            self.fileName = fileName
            self.fileSize = fileSize
            self.uti = uti
        }

        public init(name: String, size: Int, platform: Apple.AppStoreConnect.Platform) {
            self.init(assetType: "ASSET", fileName: name, fileSize: size, uti: platform.uti)
        }
    }
}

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

    @Coded
    @frozen public struct Created: JSON.Coded, Hashable, Sendable {
        public var data: Apple.AppStoreConnect.Build.Upload.File.Created.Resource

        public init(data: Apple.AppStoreConnect.Build.Upload.File.Created.Resource) {
            self.data = data
        }
    }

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

extension Apple.AppStoreConnect.Build.Upload.File.Creation {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var attributes: Apple.AppStoreConnect.Build.Upload.File
        public var relationships: Apple.AppStoreConnect.Build.Upload.File.Creation.Relationships

        public init(
            type: String,
            attributes: Apple.AppStoreConnect.Build.Upload.File,
            relationships: Apple.AppStoreConnect.Build.Upload.File.Creation.Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }

    @Coded
    @frozen public struct Relationships: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `buildUpload`; the coded key is this property's name.
        public var buildUpload: Apple.AppStoreConnect.Resource.Link

        public init(buildUpload: Apple.AppStoreConnect.Resource.Link) {
            self.buildUpload = buildUpload
        }
    }
}

extension Apple.AppStoreConnect.Build.Upload.File.Created {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var id: String
        public var attributes: Apple.AppStoreConnect.Build.Upload.File.Created.Attributes

        public init(type: String, id: String, attributes: Apple.AppStoreConnect.Build.Upload.File.Created.Attributes) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }
    }

    @Coded(nulls: .omitted)
    @frozen public struct Attributes: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: App Store Connect names this JSON field `uploadOperations`; the coded key is this property's name.
        public var uploadOperations: [Apple.AppStoreConnect.Build.Upload.File.Part]?

        public init(uploadOperations: [Apple.AppStoreConnect.Build.Upload.File.Part]? = nil) {
            self.uploadOperations = uploadOperations
        }
    }
}

extension Apple.AppStoreConnect.Build.Upload.File.Commit {
    @Coded
    @frozen public struct Resource: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var id: String
        public var attributes: Apple.AppStoreConnect.Build.Upload.File.Commit.Attributes

        public init(type: String, id: String, attributes: Apple.AppStoreConnect.Build.Upload.File.Commit.Attributes) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }
    }

    @Coded
    @frozen public struct Attributes: JSON.Coded, Hashable, Sendable {
        public var uploaded: Bool

        public init(uploaded: Bool) {
            self.uploaded = uploaded
        }
    }
}
