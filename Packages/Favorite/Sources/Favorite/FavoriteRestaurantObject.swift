import Foundation
import RealmSwift

public class FavoriteRestaurantObject: Object {
    @Persisted(primaryKey: true) var id = ""
    @Persisted var name = ""
    @Persisted var city = ""
    @Persisted var rating: Double?
    @Persisted var imageURL = ""
    @Persisted var addedAt = Date()

    override public static func primaryKey() -> String? {
        "id"
    }
}
