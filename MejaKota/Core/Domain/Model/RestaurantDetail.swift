import Foundation

struct RestaurantDetail: Equatable, Identifiable {
    let id: String
    let name: String
    let city: String?
    let address: String?
    let rating: Double?
    let imageURL: URL?
    let listImageURL: URL?
    let description: String?
    let categories: [String]
    let foods: [String]
    let drinks: [String]
    let reviews: [RestaurantReview]
}

struct RestaurantReview: Equatable, Identifiable {
    let id: String
    let name: String
    let review: String
    let date: String
}
