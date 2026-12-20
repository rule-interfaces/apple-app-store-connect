public import JSON
public import JSON_Macros

extension Apple.App.Store.Connect {
    @Coded
    @frozen public struct Error: JSON.Coded, Hashable, Sendable {
        public var errors: [Apple.App.Store.Connect.Error.Entry]

        public init(errors: [Apple.App.Store.Connect.Error.Entry]) {
            self.errors = errors
        }
    }
}

extension Apple.App.Store.Connect.Error: CustomStringConvertible {
    public var description: String {
        errors.map { [$0.title, $0.detail].compactMap(\.self).joined(separator: ": ") }.joined(separator: "; ")
    }
}
