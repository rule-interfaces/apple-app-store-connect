# apple-app-store-connect

The App Store Connect web API as an interface: the API key and its token, the upload of a build, the records, reports and files of an app, and the webhook's signature and event.

Start from `Apple.App.Store.Connect.Key`, read from the `.p8` file Apple gives out, and sign an `Apple.App.Store.Connect.Token` with it. A token is an ES256 JSON Web Token that lives from one second to 20 minutes.

`Apple.App.Store.Connect.API` holds the requests a build upload makes, as HTTP operations: find the app by its bundle identifier, create a build upload, add its file, and commit the file once its parts are sent.

`Apple.App.Store.Connect.Records` reads an app's records a page at a time: `page(_:)` takes an `Apple.App.Store.Connect.Address`, such as `.builds(app:)` or `.app(_:_:)`, and gives a `Page` whose `records` keep the JSON Apple wrote beside their type, id and creation date, and whose `next` is the address of the next page. `record.attributes(_:)` reads the attributes of a known kind. `report(_:)` gives a sales or finance report, and `Apple.App.Store.Connect.Files` a file at an address Apple signed, which takes no token; `Content.inflated()` reads the gzip both come in.

A webhook is Apple's when `Apple.App.Store.Connect.Webhook.Signature`, read from the request's `X-Apple-Signature`, verifies the body's bytes with the secret; an empty secret verifies nothing. `Apple.App.Store.Connect.Webhook.Event` is what the body says: its type, its moment and the resource it is about.

With the trait `HTTPClient`, `Apple.App.Store.Connect.client(token:over:)` sends to the API's origin with the token, and `Apple.App.Store.Connect.Build.Delivery` delivers one package: it finds the app, creates the upload and the file, sends each part to Apple's storage without the token, and commits the file.

With the trait `Release`, `Release.App.Upload.connect(key:now:network:reading:)` answers release's upload contract. It reads the bundle identifier, version and build from the archive's `Info.plist`, takes the one `.ipa` (iOS) or `.pkg` (macOS) in the folder `export-<platform>` beside the archive, and delivers it. Each request to the API carries a token signed at the time it is sent, so an upload that takes longer than a token lives still commits.
