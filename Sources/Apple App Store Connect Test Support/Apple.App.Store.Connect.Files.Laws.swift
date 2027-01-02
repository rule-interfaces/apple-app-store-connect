public import Apple_App_Store_Connect
public import HTTP_Router_Test_Support

extension Apple.App.Store.Connect.Files {
    public enum Laws {}
}

extension Apple.App.Store.Connect.Files.Laws {
    public static func reads(_ call: Apple.App.Store.Connect.Files.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Apple.App.Store.Connect.Files.router)
    }
}
