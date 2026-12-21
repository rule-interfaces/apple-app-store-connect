public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension Apple.App.Store.Connect.Address {
    @frozen public struct Part: Sendable, Hashable {
        public init() {}
    }
}

extension Apple.App.Store.Connect.Address.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = Apple.App.Store.Connect.Address

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) -> Apple.App.Store.Connect.Address {
        Apple.App.Store.Connect.Address(uri: try HTTP.Target.Value().parse(&input))
    }

    public func serialize(_ output: Apple.App.Store.Connect.Address, into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        try HTTP.Target.Value().serialize(output.uri, into: &buffer)
    }
}
