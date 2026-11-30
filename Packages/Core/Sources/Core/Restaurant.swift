import Foundation

public struct Restaurant: Equatable, Identifiable {
    public let id: String
    public let name: String
    public let city: String?
    public let rating: Double?
    public let imageURL: URL?

    public init(
        id: String,
        name: String,
        city: String?,
        rating: Double?,
        imageURL: URL?
    ) {
        self.id = id
        self.name = name
        self.city = city
        self.rating = rating
        self.imageURL = imageURL
    }
}
