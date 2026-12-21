import Coder_Macros
public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect.Analytics {
    @Coded(nulls: .omitted)
    @frozen public struct Instance: JSON.Coded, Hashable, Sendable {
        public var granularity: String?
        @Named("processingDate") public var day: String?

        public init(granularity: String? = nil, day: String? = nil) {
            self.granularity = granularity
            self.day = day
        }
    }
}
