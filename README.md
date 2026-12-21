# apple-app-store-connect

The App Store Connect web API as an interface, as far as `Release.App.Store` asks of it: the API key and its token, and the upload of a build.

Start from `Apple.App.Store.Connect.Key`, read from the `.p8` file Apple gives out, and sign an `Apple.App.Store.Connect.Token` with it. A token is an ES256 JSON Web Token that lives from one second to 20 minutes.

`Apple.App.Store.Connect.API` holds the requests a build upload makes, as HTTP operations: find the app by its bundle identifier, create a build upload, add its file, and commit the file once its parts are sent.

With the trait `HTTPClient`, `Apple.App.Store.Connect.client(token:over:)` sends to the API's origin with the token, and `Apple.App.Store.Connect.Build.Delivery` delivers one package: it finds the app, creates the upload and the file, sends each part to Apple's storage without the token, and commits the file.

With the trait `Release`, `Release.App.Upload.connect(key:now:network:reading:)` answers release's upload contract. It reads the bundle identifier, version and build from the archive's `Info.plist`, takes the one `.ipa` (iOS) or `.pkg` (macOS) in the folder `export-<platform>` beside the archive, and delivers it. Each request to the API carries a token signed at the time it is sent, so an upload that takes longer than a token lives still commits.
