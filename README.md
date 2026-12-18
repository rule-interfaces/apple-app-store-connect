# apple-app-store-connect

The App Store Connect web API as an interface, as far as `Release.App.Store` asks of it: the API key and its token, and the upload of a build.

Start from `Apple.AppStoreConnect.Key`, read from the `.p8` file Apple gives out, and sign an `Apple.AppStoreConnect.Token` with it. A token is an ES256 JSON Web Token that lives from one second to 20 minutes.

Not yet here: the build upload requests, and the answer to `Release.App.Upload` behind the trait `Release`.
