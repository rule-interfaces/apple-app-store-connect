#if Token
    public import Apple_App_Store_Connect
    public import Cardinal

    extension Apple.App.Store.Connect.Token {
        public enum Error: Swift.Error, Hashable, Sendable {
            case lifetime(Cardinal)

            case identifier

            case issued(Cardinal)
        }
    }
#endif
