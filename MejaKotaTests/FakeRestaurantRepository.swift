import Combine
import Core
import Favorite

enum FakeRestaurantError: Error, Equatable {
    case loadFailed
}

nonisolated final class FakeRestaurantRepository: RestaurantRepositoryProtocol {
    private(set) var lastAddedFavorite: Restaurant?
    private(set) var lastRemovedFavoriteID: String?
    private(set) var storedFavorites: [Restaurant] = []

    func getFavorites() -> AnyPublisher<[Restaurant], Error> {
        Just(storedFavorites)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func isFavorite(id: String) -> AnyPublisher<Bool, Error> {
        let isStored = storedFavorites.contains { $0.id == id }
        return Just(isStored)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error> {
        lastAddedFavorite = restaurant
        if storedFavorites.contains(where: { $0.id == restaurant.id }) == false {
            storedFavorites.append(restaurant)
        }
        return Just(())
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func removeFavorite(id: String) -> AnyPublisher<Void, Error> {
        lastRemovedFavoriteID = id
        storedFavorites.removeAll { $0.id == id }
        return Just(())
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
