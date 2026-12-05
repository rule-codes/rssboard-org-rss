public import Cardinal
public import IETF_RFC_3986

extension RSSBoard.RSS {

    public struct Enclosure: Hashable, Sendable {
        public let url: IETF.RFC.`3986`.URI
        public let length: Int
        public let type: String

        public init(
            url: some IETF.RFC.`3986`.URI.Representable,
            length: Cardinal,
            type: String
        ) {
            self.url = url.uri
            self.length = Int(clamping: length)
            self.type = type
        }
    }
}

extension RSSBoard.RSS.Enclosure {

    @available(*, deprecated, message: "rewrite: Enclosure.init(url: $0, length: Cardinal(UInt($1)), type: $2)")
    @_disfavoredOverload
    public init(
        url: some IETF.RFC.`3986`.URI.Representable,
        length: Int,
        type: String
    ) {
        self.init(url: url, length: Cardinal(UInt(length)), type: type)
    }
}
