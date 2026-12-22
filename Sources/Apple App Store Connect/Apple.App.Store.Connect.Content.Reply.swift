import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension Apple.App.Store.Connect.Content {
    @frozen public struct Reply: Sendable {
        public init() {}
    }
}

extension Apple.App.Store.Connect.Content.Reply: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Apple.App.Store.Connect.Content

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Apple.App.Store.Connect.Content {
        guard input.status == .ok else { throw .mismatch }
        defer { input.content = nil }
        return Apple.App.Store.Connect.Content(bytes: input.content ?? [])
    }

    public func serialize(_ output: Apple.App.Store.Connect.Content, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        buffer.status = .ok
        buffer.content = output.bytes
    }
}

extension Apple.App.Store.Connect.Content.Reply: Swift.Equatable {}
extension Apple.App.Store.Connect.Content.Reply: Swift.Hashable {}
