public struct RestaurantSearchResponse: Decodable, APIEnvelope, Sendable {
    let error: Bool
    let restaurants: [RestaurantResponse]

    public init(error: Bool, restaurants: [RestaurantResponse]) {
        self.error = error
        self.restaurants = restaurants
    }
}
