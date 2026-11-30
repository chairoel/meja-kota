public struct RestaurantDetailItemResponse: Decodable, Sendable {
    public let id: String
    let name: String?
    let description: String?
    let city: String?
    let address: String?
    let pictureId: String?
    let categories: [CategoryResponse]?
    let menus: MenusResponse?
    let rating: Double?
    let customerReviews: [ReviewResponse]?

    public init(
        id: String,
        name: String?,
        description: String?,
        city: String?,
        address: String?,
        pictureId: String?,
        categories: [CategoryResponse]?,
        menus: MenusResponse?,
        rating: Double?,
        customerReviews: [ReviewResponse]?
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.city = city
        self.address = address
        self.pictureId = pictureId
        self.categories = categories
        self.menus = menus
        self.rating = rating
        self.customerReviews = customerReviews
    }
}
