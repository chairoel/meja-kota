public struct ReviewResponse: Decodable, Sendable {
    let name: String?
    let review: String?
    let date: String?

    public init(name: String?, review: String?, date: String?) {
        self.name = name
        self.review = review
        self.date = date
    }
}
