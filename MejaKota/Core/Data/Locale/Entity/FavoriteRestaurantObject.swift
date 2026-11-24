import Foundation
import RealmSwift

nonisolated class FavoriteRestaurantObject: Object {
    @Persisted(primaryKey: true) var id = ""
    @Persisted var name = ""
    @Persisted var city = ""
    @Persisted var rating: Double?
    @Persisted var imageURL = ""
    @Persisted var addedAt = Date()

    override static func primaryKey() -> String? {
        "id"
    }
}
