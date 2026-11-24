nonisolated struct RestaurantDetailResponse: Decodable, APIEnvelope, Sendable {
    let error: Bool
    let message: String?
    let restaurant: RestaurantDetailItemResponse
}

nonisolated struct RestaurantDetailItemResponse: Decodable, Sendable {
    let id: String
    let name: String?
    let description: String?
    let city: String?
    let address: String?
    let pictureId: String?
    let categories: [CategoryResponse]?
    let menus: MenusResponse?
    let rating: Double?
    let customerReviews: [ReviewResponse]?
}

nonisolated struct CategoryResponse: Decodable, Sendable {
    let name: String?
}

nonisolated struct MenusResponse: Decodable, Sendable {
    let foods: [MenuItemResponse]?
    let drinks: [MenuItemResponse]?
}

nonisolated struct MenuItemResponse: Decodable, Sendable {
    let name: String?
}

nonisolated struct ReviewResponse: Decodable, Sendable {
    let name: String?
    let review: String?
    let date: String?
}
