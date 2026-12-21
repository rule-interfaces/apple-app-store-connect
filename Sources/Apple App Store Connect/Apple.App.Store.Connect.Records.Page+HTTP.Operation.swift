public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import JSON

extension Apple.App.Store.Connect.Records.Page: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Apple.App.Store.Connect.Address.Part()
    }
}
