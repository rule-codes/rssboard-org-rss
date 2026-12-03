public import RFC_3986

extension RSS {

    public struct Enclosure: Hashable, Sendable {
        public let url: IETF.RFC.`3986`.URI
        public let length: Int
        public let type: String

        public init(
            url: some IETF.RFC.`3986`.URI.Representable,
            length: Int,
            type: String
        ) {
            self.url = url.uri
            self.length = length
            self.type = type
        }
    }
}
