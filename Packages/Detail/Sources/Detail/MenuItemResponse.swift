public struct MenuItemResponse: Decodable, Sendable {
    let name: String?

    public init(name: String?) {
        self.name = name
    }
}
