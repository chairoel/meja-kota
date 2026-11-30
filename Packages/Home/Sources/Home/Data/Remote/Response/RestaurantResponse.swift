public struct RestaurantResponse: Decodable, Sendable {
    public let id: String
    let name: String?
    let pictureId: String?
    let city: String?
    let rating: Double?

    public init(
        id: String,
        name: String?,
        pictureId: String?,
        city: String?,
        rating: Double?
    ) {
        self.id = id
        self.name = name
        self.pictureId = pictureId
        self.city = city
        self.rating = rating
    }
}
