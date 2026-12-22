import Apple_App_Store_Connect
import IETF_RFC_3986
import Testing

@Suite
struct `Apple.App.Store.Connect.Address Tests` {
    typealias Address = Apple.App.Store.Connect.Address

    static let expected: [(Address, String)] = [
        (.app("A1", .app), "/v1/apps/A1"),
        (.app("A1", .versions), "/v1/apps/A1/appStoreVersions?limit=200"),
        (.app("A1", .reviews), "/v1/apps/A1/customerReviews?sort=-createdDate&limit=200"),
        (.testers(app: "A1"), "/v1/betaTesters?filter%5Bapps%5D=A1&limit=200"),
        (.log(crash: "C1"), "/v1/betaFeedbackCrashSubmissions/C1/crashLog"),
        (.usages(testersOf: "A1"), "/v1/apps/A1/metrics/betaTesterUsages?groupBy=betaTesters&limit=200"),
        (.usages(build: "B1"), "/v1/builds/B1/metrics/betaBuildUsages"),
        (.usages(linkOf: "G1"), "/v1/betaGroups/G1/metrics/publicLinkUsages"),
        (
            .finance(vendor: "12345", month: "2026-11"),
            "/v1/financeReports?filter%5BregionCode%5D=ZZ&filter%5BreportType%5D=FINANCIAL&filter%5BvendorNumber%5D=12345&filter%5BreportDate%5D=2026-11"
        ),
        (.reports(request: "R1"), "/v1/analyticsReportRequests/R1/reports?limit=200"),
        (.instances(report: "R1"), "/v1/analyticsReports/R1/instances?limit=200"),
        (.segments(instance: "I1"), "/v1/analyticsReportInstances/I1/segments?limit=200"),
    ]

    @Test(arguments: expected)
    func `each resource is asked at the path and query Apple gives it`(address: Address, expected: String) {
        #expect(address.uri.value == expected)
    }
}
