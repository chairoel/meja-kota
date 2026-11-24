import Combine
import Foundation

enum RestaurantRepositoryError: LocalizedError {
    case favoriteUnavailable

    var errorDescription: String? {
        switch self {
        case .favoriteUnavailable:
            "Favorit belum tersedia."
        }
    }
}

final class RestaurantRepository: RestaurantRepositoryProtocol {
    private let remoteDataSource: RemoteDataSource

    init(remoteDataSource: RemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }

    func getRestaurants() -> AnyPublisher<[Restaurant], Error> {
        remoteDataSource.getRestaurants()
            .map { RestaurantMapper.mapResponsesToDomains($0.restaurants) }
            .eraseToAnyPublisher()
    }

    func searchRestaurants(query: String) -> AnyPublisher<[Restaurant], Error> {
        remoteDataSource.searchRestaurants(query: query)
            .map { RestaurantMapper.mapResponsesToDomains($0.restaurants) }
            .eraseToAnyPublisher()
    }

    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error> {
        remoteDataSource.getRestaurant(id: id)
            .map { RestaurantMapper.mapDetailResponseToDomain($0.restaurant) }
            .eraseToAnyPublisher()
    }

    func getFavorites() -> AnyPublisher<[Restaurant], Error> {
        unavailableFavorite()
    }

    func isFavorite(id: String) -> AnyPublisher<Bool, Error> {
        unavailableFavorite()
    }

    func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error> {
        unavailableFavorite()
    }

    func removeFavorite(id: String) -> AnyPublisher<Void, Error> {
        unavailableFavorite()
    }

    private func unavailableFavorite<Output>() -> AnyPublisher<Output, Error> {
        Fail(error: RestaurantRepositoryError.favoriteUnavailable)
            .eraseToAnyPublisher()
    }
}
