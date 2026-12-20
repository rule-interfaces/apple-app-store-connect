public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Apple.App.Store.Connect.Build.Uploads.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/buildUploads"
        HTTP.Body.json(Apple.App.Store.Connect.Build.Upload.Creation.self)
    }
}
