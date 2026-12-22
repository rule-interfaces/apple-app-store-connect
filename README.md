# apple-app-store-connect

Apple's App Store Connect web API, for Swift

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/apple-app-store-connect", branch: "main")`
- `.product(name: "Apple App Store Connect", package: "apple-app-store-connect")`
- `.product(name: "Apple App Store Connect HTTP Client", package: "apple-app-store-connect")`
- `.product(name: "Apple App Store Connect Release", package: "apple-app-store-connect")`

## Products

- `Apple App Store Connect` (library)
- `Apple App Store Connect HTTP Client` (library)
- `Apple App Store Connect Release` (library)

## Traits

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

- `Apple` (enum)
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
- `Apple.App.Store.Connect.Content.Archive` (enum)
- `Apple.App.Store.Connect.Content.Archive.Error` (enum)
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
- `Apple.App.Store.Connect.Key` (struct)
- `Apple.App.Store.Connect.Key.Error` (enum)
- `Apple.App.Store.Connect.Page` (struct)
- `Apple.App.Store.Connect.Platform` (enum)
- `Apple.App.Store.Connect.Record` (struct)
- `Apple.App.Store.Connect.Records` (struct)
- `Apple.App.Store.Connect.Records.Interface` (protocol)
- `Apple.App.Store.Connect.Resource` (struct)
- `Apple.App.Store.Connect.Resource.Link` (struct)
- `Apple.App.Store.Connect.Token` (struct)
- `Apple.App.Store.Connect.Token.Error` (enum)
- `Apple.App.Store.Connect.Webhook` (enum)
- `Apple.App.Store.Connect.Webhook.Event` (struct)
- `Apple.App.Store.Connect.Webhook.Signature` (struct)

### Apple_App_Store_Connect_HTTP_Client

- `Apple.App.Store.Connect.Build.Delivery` (struct)
- `Apple.App.Store.Connect.Build.Delivery.Failure` (enum)
- `Apple.App.Store.Connect.Build.Delivery.Package` (struct)

## Operations

### `Apple.App.Store.Connect.Apps`

- `find(bundle:)`: `GET /`

### `Apple.App.Store.Connect.Build.Upload.Files`

- `create(_:)`: `POST /`
- `commit(id:_:)`: `PATCH /`

### `Apple.App.Store.Connect.Build.Uploads`

- `create(_:)`: `POST /`

### `Apple.App.Store.Connect.Files`

- `file(_:)`: `GET {address}`

### `Apple.App.Store.Connect.Records`

- `report(_:)`: `GET /`
- `page(_:)`: `GET /`
- `request(_:)`: `POST /`
