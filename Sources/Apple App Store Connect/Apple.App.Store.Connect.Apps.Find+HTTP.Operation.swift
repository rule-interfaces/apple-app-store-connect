public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Apple.App.Store.Connect.Apps.Find: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps"
        HTTP.Query.Field<String>("filter[bundleId]")
    }
}
