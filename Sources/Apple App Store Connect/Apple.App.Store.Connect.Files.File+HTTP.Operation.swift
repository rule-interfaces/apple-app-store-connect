public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension Apple.App.Store.Connect.Files.File: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Target.Value()
    }
}
