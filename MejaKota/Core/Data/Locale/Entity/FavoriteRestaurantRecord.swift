import Foundation

nonisolated struct FavoriteRestaurantRecord: Equatable {
    let id: String
    let name: String
    let city: String
    let rating: Double?
    let imageURL: String
    let addedAt: Date
}
