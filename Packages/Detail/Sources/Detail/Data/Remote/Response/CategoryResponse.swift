public struct CategoryResponse: Decodable, Sendable {
    let name: String?

    public init(name: String?) {
        self.name = name
    }
}
