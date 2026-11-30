import Combine
import Core
@testable import MejaKota

enum FakeRestaurantError: Error, Equatable {
    case loadFailed
}

final class FakeRestaurantRepository: RestaurantRepositoryProtocol {
    var restaurantsResult: Result<[Restaurant], Error> = .success([])
    var searchResult: Result<[Restaurant], Error> = .success([])
    var detailResult: Result<RestaurantDetail, Error> = .failure(FakeRestaurantError.loadFailed)

    private(set) var searchCallCount = 0
    private(set) var lastSearchQuery: String?
    private(set) var lastDetailID: String?
    private(set) var lastAddedFavorite: Restaurant?
    private(set) var lastRemovedFavoriteID: String?
    private(set) var storedFavorites: [Restaurant] = []

    func getRestaurants() -> AnyPublisher<[Restaurant], Error> {
        publisher(for: restaurantsResult)
    }

    func searchRestaurants(query: String) -> AnyPublisher<[Restaurant], Error> {
        searchCallCount += 1
        lastSearchQuery = query
        return publisher(for: searchResult)
    }

    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error> {
        lastDetailID = id
        return publisher(for: detailResult)
    }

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

    private func publisher<T>(for result: Result<T, Error>) -> AnyPublisher<T, Error> {
        switch result {
        case .success(let value):
            return Just(value)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        case .failure(let error):
            return Fail(error: error).eraseToAnyPublisher()
        }
    }
}
