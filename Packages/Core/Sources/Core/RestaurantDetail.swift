import Foundation

public struct RestaurantDetail: Equatable, Identifiable {
    public let id: String
    public let name: String
    public let city: String?
    public let address: String?
    public let rating: Double?
    public let imageURL: URL?
    public let listImageURL: URL?
    public let description: String?
    public let categories: [String]
    public let foods: [String]
    public let drinks: [String]
    public let reviews: [RestaurantReview]

    public init(
        id: String,
        name: String,
        city: String?,
        address: String?,
        rating: Double?,
        imageURL: URL?,
        listImageURL: URL?,
        description: String?,
        categories: [String],
        foods: [String],
        drinks: [String],
        reviews: [RestaurantReview]
    ) {
        self.id = id
        self.name = name
        self.city = city
        self.address = address
        self.rating = rating
        self.imageURL = imageURL
        self.listImageURL = listImageURL
        self.description = description
        self.categories = categories
        self.foods = foods
        self.drinks = drinks
        self.reviews = reviews
    }
}

public struct RestaurantReview: Equatable, Identifiable {
    public let id: String
    public let name: String
    public let review: String
    public let date: String

    public init(id: String, name: String, review: String, date: String) {
        self.id = id
        self.name = name
        self.review = review
        self.date = date
    }
}
