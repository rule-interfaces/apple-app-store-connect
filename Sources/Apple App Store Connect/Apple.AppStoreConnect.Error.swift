public import JSON
public import JSON_Macros

extension Apple.AppStoreConnect {
    @Coded
    @frozen public struct Error: JSON.Coded, Hashable, Sendable {
        public var errors: [Apple.AppStoreConnect.Error.Entry]

        public init(errors: [Apple.AppStoreConnect.Error.Entry]) {
            self.errors = errors
        }
    }
}

extension Apple.AppStoreConnect.Error: CustomStringConvertible {
    public var description: String {
        errors.map { [$0.title, $0.detail].compactMap(\.self).joined(separator: ": ") }.joined(separator: "; ")
    }
}
