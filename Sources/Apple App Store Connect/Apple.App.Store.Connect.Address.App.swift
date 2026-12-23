extension Apple.App.Store.Connect.Address {
    @frozen public enum App: String, CaseIterable, Hashable, Sendable {
        case app = ""
        case infos = "appInfos"
        case versions = "appStoreVersions"
        case reviews = "customerReviews"
        case prices = "appPriceSchedule"
        case purchases = "inAppPurchasesV2"
        case subscriptions = "subscriptionGroups"
        case review = "betaAppReviewDetail"
        case license = "betaLicenseAgreement"
        case localizations = "betaAppLocalizations"
        case prereleases = "preReleaseVersions"
        case pages = "appCustomProductPages"
        case events = "appEvents"
        case submissions = "reviewSubmissions"
        case webhooks
        case groups = "betaGroups"
        case screenshots = "betaFeedbackScreenshotSubmissions"
        case crashes = "betaFeedbackCrashSubmissions"
        case analytics = "analyticsReportRequests"
    }
}

extension Apple.App.Store.Connect.Address.App {
    var query: [(name: String, value: String)] {
        switch self {
        case .reviews:
            [("sort", "-createdDate"), ("limit", "200")]

        case .versions, .purchases, .subscriptions, .prereleases, .groups, .screenshots, .crashes:
            [("limit", "200")]

        case .app, .infos, .prices, .review, .license, .localizations, .pages, .events, .submissions, .webhooks, .analytics:
            []
        }
    }
}

extension Apple.App.Store.Connect.Address {
    public static func app(_ app: String, _ part: App) -> Self {
        Self(["apps", app] + (part == .app ? [] : [part.rawValue]), part.query)
    }
}
