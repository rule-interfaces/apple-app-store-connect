#if Release
    public import Apple_App_Store_Connect
    public import Release_App

    extension Apple.App.Store.Connect.Platform {
        public init(_ platform: Release.App.Store.Platform) {
            switch platform {
            case .macOS: self = .macOS
            case .iOS: self = .iOS
            }
        }
    }
#endif
