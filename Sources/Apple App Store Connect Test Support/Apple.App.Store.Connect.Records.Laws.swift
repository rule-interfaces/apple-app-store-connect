public import Apple_App_Store_Connect
public import HTTP_Router_Test_Support

extension Apple.App.Store.Connect.Records {
    public enum Laws {}
}

extension Apple.App.Store.Connect.Records.Laws {
    public static func reads(_ call: Apple.App.Store.Connect.Records.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Apple.App.Store.Connect.Records.router)
    }
}
