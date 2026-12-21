extension Apple.App.Store.Connect.Address {
    public static func app(_ app: String, _ part: App) -> Self {
        Self(["apps", app] + (part == .app ? [] : [part.rawValue]), part.query)
    }

    public static func testers(app: String) -> Self {
        Self(["betaTesters"], [("filter[apps]", app), ("limit", "200")])
    }

    public static func builds(app: String) -> Self {
        Self(["builds"], [("filter[app]", app), ("limit", "200")])
    }

    public static func log(crash: String) -> Self {
        Self(["betaFeedbackCrashSubmissions", crash, "crashLog"])
    }
}

extension Apple.App.Store.Connect.Address {
    public static func usages(testersOf app: String) -> Self {
        Self(["apps", app, "metrics", "betaTesterUsages"], [("groupBy", "betaTesters"), ("limit", "200")])
    }

    public static func usages(build: String) -> Self {
        Self(["builds", build, "metrics", "betaBuildUsages"])
    }

    public static func usages(linkOf group: String) -> Self {
        Self(["betaGroups", group, "metrics", "publicLinkUsages"])
    }
}

extension Apple.App.Store.Connect.Address {
    public static func sales(vendor: String, day: String) -> Self {
        Self(
            ["salesReports"],
            [
                ("filter[frequency]", "DAILY"), ("filter[reportType]", "SALES"), ("filter[reportSubType]", "SUMMARY"),
                ("filter[vendorNumber]", vendor), ("filter[reportDate]", day),
            ]
        )
    }

    public static func finance(vendor: String, month: String) -> Self {
        Self(
            ["financeReports"],
            [("filter[regionCode]", "ZZ"), ("filter[reportType]", "FINANCIAL"), ("filter[vendorNumber]", vendor), ("filter[reportDate]", month)]
        )
    }
}

extension Apple.App.Store.Connect.Address {
    public static func reports(request: String) -> Self {
        Self(["analyticsReportRequests", request, "reports"], [("limit", "200")])
    }

    public static func instances(report: String) -> Self {
        Self(["analyticsReports", report, "instances"], [("limit", "200")])
    }

    public static func segments(instance: String) -> Self {
        Self(["analyticsReportInstances", instance, "segments"], [("limit", "200")])
    }
}
