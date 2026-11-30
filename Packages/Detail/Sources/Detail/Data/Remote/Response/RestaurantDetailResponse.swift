public struct RestaurantDetailResponse: Decodable, APIEnvelope, Sendable {
    let error: Bool
    let restaurant: RestaurantDetailItemResponse

    public init(error: Bool, restaurant: RestaurantDetailItemResponse) {
        self.error = error
        self.restaurant = restaurant
    }
}
