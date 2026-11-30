import Foundation

public struct FavoriteRestaurantRecord: Equatable {
    public let id: String
    public let name: String
    public let city: String
    public let rating: Double?
    public let imageURL: String
    public let addedAt: Date

    public init(
        id: String,
        name: String,
        city: String,
        rating: Double?,
        imageURL: String,
        addedAt: Date
    ) {
        self.id = id
        self.name = name
        self.city = city
        self.rating = rating
        self.imageURL = imageURL
        self.addedAt = addedAt
    }
}
