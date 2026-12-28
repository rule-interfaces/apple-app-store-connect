#if Token
    public import Apple_App_Store_Connect
    extension Apple.App.Store.Connect.Key {
        public enum Error: Swift.Error, Hashable, Sendable {
            case unreadable

            case notP256

            case invalid
        }
    }
#endif
