import Combine
import Dispatch
import RealmSwift

public final class LocaleDataSource: LocaleDataSourceProtocol {
    private let configuration: Realm.Configuration
    private let realmQueue = DispatchQueue(label: "com.chairulamri.MejaKota.realm")
    private var realm: Realm?

    public init(configuration: Realm.Configuration) {
        self.configuration = configuration
    }

    public func getFavorites() -> AnyPublisher<[FavoriteRestaurantRecord], Error> {
        perform { realm in
            let objects = realm.objects(FavoriteRestaurantObject.self)
                .sorted(byKeyPath: "addedAt", ascending: false)
            return objects.map { object in
                FavoriteRestaurantRecord(
                    id: object.id,
                    name: object.name,
                    city: object.city,
                    rating: object.rating,
                    imageURL: object.imageURL,
                    addedAt: object.addedAt
                )
            }
        }
    }

    public func isFavorite(id: String) -> AnyPublisher<Bool, Error> {
        perform { realm in
            realm.object(ofType: FavoriteRestaurantObject.self, forPrimaryKey: id) != nil
        }
    }

    public func addFavorite(_ record: FavoriteRestaurantRecord) -> AnyPublisher<Void, Error> {
        perform { realm in
            let object = FavoriteRestaurantObject()
            object.id = record.id
            object.name = record.name
            object.city = record.city
            object.rating = record.rating
            object.imageURL = record.imageURL
            object.addedAt = record.addedAt
            try realm.write {
                realm.add(object, update: .modified)
            }
        }
    }

    public func removeFavorite(id: String) -> AnyPublisher<Void, Error> {
        perform { realm in
            try realm.write {
                guard let object = realm.object(
                    ofType: FavoriteRestaurantObject.self,
                    forPrimaryKey: id
                ) else {
                    return
                }
                realm.delete(object)
            }
        }
    }

    private func perform<Output>(
        _ operation: @escaping (Realm) throws -> Output
    ) -> AnyPublisher<Output, Error> {
        let configuration = configuration
        return Future { promise in
            self.realmQueue.async {
                do {
                    let realm = try self.storedRealm(configuration: configuration)
                    let output = try operation(realm)
                    promise(.success(output))
                } catch {
                    promise(.failure(error))
                }
            }
        }
        .eraseToAnyPublisher()
    }

    private func storedRealm(configuration: Realm.Configuration) throws -> Realm {
        if let realm {
            return realm
        }
        let realm = try Realm(configuration: configuration, queue: realmQueue)
        self.realm = realm
        return realm
    }
}
