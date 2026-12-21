import Coder_Macros
public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect {
    @Coded(nulls: .omitted)
    @frozen public struct Feedback: JSON.Coded, Hashable, Sendable {
        public var screenshots: [Apple.App.Store.Connect.Feedback.Screenshot]?

        public init(screenshots: [Apple.App.Store.Connect.Feedback.Screenshot]? = nil) {
            self.screenshots = screenshots
        }
    }
}
