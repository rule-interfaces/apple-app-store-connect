public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension Apple.App.Store.Connect.Records.Report: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Apple.App.Store.Connect.Address.Part()
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Accept"), .init(unchecked: "application/a-gzip"))
    }
}
