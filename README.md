# apple-app-store-connect

An unofficial interface for the Apple API. Not affiliated with or endorsed by Apple.

Apple's App Store Connect web API, for Swift

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/apple-app-store-connect", branch: "main")`
- `.product(name: "Apple App Store Connect", package: "apple-app-store-connect")`
- `.product(name: "Apple App Store Connect Token", package: "apple-app-store-connect")`, which needs `traits: ["Token"]` on the `.package` line
- `.product(name: "Apple App Store Connect HTTP Client", package: "apple-app-store-connect")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Apple App Store Connect Release", package: "apple-app-store-connect")`, which needs `traits: ["Release"]` on the `.package` line

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Apple App Store Connect` (library)
- `Apple App Store Connect Token` (library)
- `Apple App Store Connect HTTP Client` (library)
- `Apple App Store Connect Release` (library)

## Traits

- `Token`
- `HTTPClient`
- `Release`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Apple_App_Store_Connect

- `Apple.App` (enum)
- `Apple.App.Store` (enum)
- `Apple.App.Store.Connect` (enum)
- `Apple.App.Store.Connect.API` (struct)
- `Apple.App.Store.Connect.API.Interface` (protocol)
- `Apple.App.Store.Connect.Address` (struct)
- `Apple.App.Store.Connect.Address.App` (enum)
- `Apple.App.Store.Connect.Address.Part` (struct)
- `Apple.App.Store.Connect.Address.Part.Body` (typealias)
- `Apple.App.Store.Connect.Address.Part.Buffer` (typealias)
- `Apple.App.Store.Connect.Address.Part.Failure` (typealias)
- `Apple.App.Store.Connect.Address.Part.Input` (typealias)
- `Apple.App.Store.Connect.Address.Part.Output` (typealias)
- `Apple.App.Store.Connect.Analytics` (enum)
- `Apple.App.Store.Connect.Analytics.Instance` (struct)
- `Apple.App.Store.Connect.Analytics.Report` (struct)
- `Apple.App.Store.Connect.Analytics.Request` (struct)
- `Apple.App.Store.Connect.Analytics.Request.Access` (struct)
- `Apple.App.Store.Connect.Analytics.Request.Creation` (struct)
- `Apple.App.Store.Connect.Analytics.Request.Creation.Resource` (struct)
- `Apple.App.Store.Connect.Analytics.Segment` (struct)
- `Apple.App.Store.Connect.Apps` (struct)
- `Apple.App.Store.Connect.Apps.Found` (struct)
- `Apple.App.Store.Connect.Apps.Interface` (protocol)
- `Apple.App.Store.Connect.Build` (enum)
- `Apple.App.Store.Connect.Build.Upload` (struct)
- `Apple.App.Store.Connect.Build.Upload.Created` (struct)
- `Apple.App.Store.Connect.Build.Upload.Creation` (struct)
- `Apple.App.Store.Connect.Build.Upload.Creation.Relationships` (struct)
- `Apple.App.Store.Connect.Build.Upload.Creation.Resource` (struct)
- `Apple.App.Store.Connect.Build.Upload.File` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Commit` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Commit.Attributes` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Commit.Resource` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Created` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Created.Attributes` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Created.Resource` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Creation` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Creation.Relationships` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Creation.Resource` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Part` (struct)
- `Apple.App.Store.Connect.Build.Upload.File.Part.Header` (struct)
- `Apple.App.Store.Connect.Build.Upload.Files` (struct)
- `Apple.App.Store.Connect.Build.Upload.Files.Interface` (protocol)
- `Apple.App.Store.Connect.Build.Uploads` (struct)
- `Apple.App.Store.Connect.Build.Uploads.Interface` (protocol)
- `Apple.App.Store.Connect.Content` (struct)
- `Apple.App.Store.Connect.Content.Reply` (struct)
- `Apple.App.Store.Connect.Content.Reply.Body` (typealias)
- `Apple.App.Store.Connect.Content.Reply.Buffer` (typealias)
- `Apple.App.Store.Connect.Content.Reply.Failure` (typealias)
- `Apple.App.Store.Connect.Content.Reply.Input` (typealias)
- `Apple.App.Store.Connect.Content.Reply.Output` (typealias)
- `Apple.App.Store.Connect.Error` (struct)
- `Apple.App.Store.Connect.Error.Entry` (struct)
- `Apple.App.Store.Connect.Failure` (enum)
- `Apple.App.Store.Connect.Failure.Refusal` (struct)
- `Apple.App.Store.Connect.Failure.Refusal.Body` (typealias)
- `Apple.App.Store.Connect.Failure.Refusal.Buffer` (typealias)
- `Apple.App.Store.Connect.Failure.Refusal.Failure` (typealias)
- `Apple.App.Store.Connect.Failure.Refusal.Input` (typealias)
- `Apple.App.Store.Connect.Failure.Refusal.Output` (typealias)
- `Apple.App.Store.Connect.Feedback` (struct)
- `Apple.App.Store.Connect.Feedback.Screenshot` (struct)
- `Apple.App.Store.Connect.Files` (struct)
- `Apple.App.Store.Connect.Files.Interface` (protocol)
- `Apple.App.Store.Connect.Page` (struct)
- `Apple.App.Store.Connect.Platform` (enum)
- `Apple.App.Store.Connect.Record` (struct)
- `Apple.App.Store.Connect.Records` (struct)
- `Apple.App.Store.Connect.Records.Interface` (protocol)
- `Apple.App.Store.Connect.Resource` (struct)
- `Apple.App.Store.Connect.Resource.Link` (struct)
- `Apple.App.Store.Connect.Webhook` (enum)
- `Apple.App.Store.Connect.Webhook.Event` (struct)
- `Apple.App.Store.Connect.Webhook.Signature` (struct)

### Apple_App_Store_Connect_HTTP_Client

- `Apple.App.Store.Connect.Build.Delivery` (struct)
- `Apple.App.Store.Connect.Build.Delivery.Failure` (enum)
- `Apple.App.Store.Connect.Build.Delivery.Package` (struct)

### Apple_App_Store_Connect_Token

- `Apple.App.Store.Connect.Key` (struct)
- `Apple.App.Store.Connect.Key.Error` (enum)
- `Apple.App.Store.Connect.Token` (struct)
- `Apple.App.Store.Connect.Token.Error` (enum)

## Operations

### `Apple.App.Store.Connect.Apps`

- `find(bundle:)`: `GET /v1/apps`

### `Apple.App.Store.Connect.Build.Upload.Files`

- `create(_:)`: `POST /v1/buildUploadFiles`
- `commit(id:_:)`: `PATCH /v1/buildUploadFiles/{id}`

### `Apple.App.Store.Connect.Build.Uploads`

- `create(_:)`: `POST /v1/buildUploads`

### `Apple.App.Store.Connect.Files`

- `file(_:)`: `GET {address}`

### `Apple.App.Store.Connect.Records`

- `report(_:)`: `GET`, route not read
- `page(_:)`: `GET`, route not read
- `request(_:)`: `POST /v1/analyticsReportRequests`
