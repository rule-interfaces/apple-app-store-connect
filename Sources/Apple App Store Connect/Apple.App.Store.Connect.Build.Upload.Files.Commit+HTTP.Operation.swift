public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Apple.App.Store.Connect.Build.Upload.Files.Commit: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/buildUploadFiles"
        \.id
        HTTP.Body.json(Apple.App.Store.Connect.Build.Upload.File.Commit.self)
    }
}
