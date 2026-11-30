struct RestaurantDetailItem: Equatable {
    let id: String
    let name: String?
    let description: String?
    let city: String?
    let address: String?
    let pictureId: String?
    let categories: [String?]
    let foods: [String?]
    let drinks: [String?]
    let rating: Double?
    let reviews: [RestaurantDetailReview]
}
