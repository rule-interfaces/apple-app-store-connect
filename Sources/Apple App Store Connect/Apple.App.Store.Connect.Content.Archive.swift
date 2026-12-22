public import Byte
import IETF_RFC_1951
import ISO_21320

extension Apple.App.Store.Connect.Content {
    @frozen public enum Archive {}
}

extension Apple.App.Store.Connect.Content {
    public func inflated() throws(Archive.Error) -> [Byte] {
        var output: [Byte] = []
        var rest = ArraySlice(bytes)
        repeat {
            let start = try Archive.start(rest)
            let member: [Byte]
            do throws(IETF.RFC.`1951`.Error) {
                member = try IETF.RFC.`1951`.decompress(rest[start...])
            } catch {
                throw .malformed
            }
            rest = try Archive.rest(rest[start...], after: member)
            output += member
        } while !rest.isEmpty
        return output
    }
}

extension Apple.App.Store.Connect.Content.Archive {
    static let magic: [UInt8] = [0x1F, 0x8B, 0x08]

    static func start(_ member: ArraySlice<Byte>) throws(Error) -> Int {
        guard member.count >= 18, member.prefix(3).map(\.bitPattern) == magic else { throw .malformed }
        let flags = member[member.startIndex + 3].bitPattern
        var index = member.startIndex + 10
        if flags & 0x04 != 0 {
            guard index + 2 <= member.endIndex else { throw .malformed }
            index += 2 + Int(member[index].bitPattern) + Int(member[index + 1].bitPattern) << 8
        }
        for flag: UInt8 in [0x08, 0x10] where flags & flag != 0 {
            guard index < member.endIndex, let end = member[index...].firstIndex(where: { $0.bitPattern == 0 }) else { throw .malformed }
            index = end + 1
        }
        if flags & 0x02 != 0 { index += 2 }
        guard index + 8 < member.endIndex else { throw .malformed }
        return index
    }

    static func rest(_ stream: ArraySlice<Byte>, after member: [Byte]) throws(Error) -> ArraySlice<Byte> {
        let trailer = [ISO.`21320`.CRC.`32`.checksum(member), UInt32(truncatingIfNeeded: member.count)].flatMap { value in
            stride(from: 0, to: 32, by: 8).map { UInt8(truncatingIfNeeded: value >> UInt32($0)) }
        }
        var index = stream.startIndex
        while index + trailer.count <= stream.endIndex {
            let end = index + trailer.count
            if stream[index].bitPattern == trailer[0], stream[index..<end].map(\.bitPattern) == trailer,
                end == stream.endIndex || stream[end...].prefix(3).map(\.bitPattern) == magic
            {
                return stream[end...]
            }
            index += 1
        }
        throw .corrupted
    }
}
