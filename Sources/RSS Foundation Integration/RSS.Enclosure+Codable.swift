import RFC_3986_Foundation_Integration
public import RSS
internal import RFC_3986

extension RSS.Enclosure: Encodable, Decodable {

    enum CodingKeys: String, CodingKey {
        case url
        case length
        case type
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            url: try container.decode(IETF.RFC.`3986`.URI.self, forKey: .url),
            length: try container.decode(Int.self, forKey: .length),
            type: try container.decode(String.self, forKey: .type)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(url, forKey: .url)
        try container.encode(length, forKey: .length)
        try container.encode(type, forKey: .type)
    }
}
