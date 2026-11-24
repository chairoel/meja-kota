nonisolated struct RestaurantResponse: Decodable, Sendable {
    let id: String
    let name: String?
    let description: String?
    let pictureId: String?
    let city: String?
    let rating: Double?
}

nonisolated struct RestaurantsResponse: Decodable, APIEnvelope, Sendable {
    let error: Bool
    let message: String?
    let count: Int?
    let restaurants: [RestaurantResponse]
}

nonisolated struct RestaurantSearchResponse: Decodable, APIEnvelope, Sendable {
    let error: Bool
    let founded: Int?
    let restaurants: [RestaurantResponse]
}
