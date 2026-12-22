#if Release
    public import Apple_App_Store_Connect
    import Apple_App_Store_Connect_HTTP_Client
    import Byte
    public import Cardinal
    public import File_System
    public import File_System_Interface
    public import HTTP
    public import HTTP_Client
    import HTTP_Router_Interface
    #if os(Windows)
        import Microsoft_Windows_32_Kernel_File
    #else
        import ISO_9945_Kernel_File
    #endif
    import Path
    import Plist
    public import Release_App
    import Version

    extension Release.App.Upload {
        public static func connect(
            key: Apple.App.Store.Connect.Key,
            now: @escaping @Sendable () -> Cardinal,
            network: HTTP.Client,
            reading: File.System.Reading
        ) -> Self {
            Self(
                ready: { _ in
                    do throws(Apple.App.Store.Connect.Token.Error) {
                        _ = try Apple.App.Store.Connect.Token(key, issued: now())
                        return nil
                    } catch {
                        return "the App Store Connect API key \(key.id) cannot sign a token: \(error)"
                    }
                },
                send: { input throws(Release.App.Failure) in
                    let package = try Self.package(input.archive, for: input.platform, reading: reading)
                    let delivery = Apple.App.Store.Connect.Build.Delivery(
                        api: Apple.App.Store.Connect.API(over: Apple.App.Store.Connect.client(key: key, now: now, over: network)),
                        network: network
                    )
                    do throws(Apple.App.Store.Connect.Build.Delivery.Failure) {
                        try await delivery.deliver(package)
                    } catch {
                        throw .init("App Store Connect did not take \(package.name): \(error)")
                    }
                }
            )
        }

        static func package(
            _ archive: Path::Path,
            for platform: Release.App.Store.Platform,
            reading: File.System.Reading
        ) throws(Release.App.Failure) -> Apple.App.Store.Connect.Build.Delivery.Package {
            let plist: [Byte]
            do {
                plist = try reading.bytes(at: archive / ("Info.plist" as Path::Path))
            } catch {
                throw .init("\(archive.string) has no Info.plist")
            }
            guard let info = Release.App.Info(bytes: plist.map(\.bitPattern)) else {
                throw .init("the Info.plist of \(archive.string) does not read")
            }
            let properties = info.plist["ApplicationProperties"]
            guard
                let bundle = Swift.String(properties["CFBundleIdentifier"]),
                let version = Swift.String(properties["CFBundleShortVersionString"]),
                let build = Swift.String(properties["CFBundleVersion"])
            else {
                throw .init("\(archive.string) names no bundle identifier, version and build in its ApplicationProperties")
            }
            let target = Apple.App.Store.Connect.Platform(platform)
            let suffix = target == .macOS ? ".pkg" : ".ipa"
            let folder = try Release.App.path(
                (archive.string.split(separator: "/", omittingEmptySubsequences: false).dropLast() + ["export-\(platform.rawValue)"]).joined(separator: "/")
            )
            let exported: [Swift.String]
            do {
                exported = try reading.list(at: File.Directory(folder)).map { "\($0.name)" }.filter { $0.hasSuffix(suffix) }
            } catch {
                throw .init("nothing is exported in \(folder.string)")
            }
            guard exported.count == 1, let name = exported.first else {
                throw .init("\(folder.string) holds \(exported.count) \(suffix) files, not one")
            }
            let file = try Release.App.path("\(folder.string)/\(name)")
            let bytes: [Byte]
            do {
                bytes = try reading.bytes(at: file)
            } catch {
                throw .init("could not read \(folder.string)/\(name)")
            }
            let component: Path::Path.Component
            do {
                component = try Path::Path.Component(name)
            } catch {
                throw .init("\(name) is not a file name: \(error)")
            }
            return .init(bytes: bytes, name: component, bundle: bundle, version: Version.Opaque(version), build: Version.Opaque(build), platform: target)
        }
    }
#endif
