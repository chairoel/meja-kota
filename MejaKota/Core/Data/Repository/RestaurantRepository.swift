import Combine
import Core
import Foundation

final class RestaurantRepository: RestaurantRepositoryProtocol {
    private let remoteDataSource: RemoteDataSourceProtocol
    private let localeDataSource: LocaleDataSourceProtocol

    init(remoteDataSource: RemoteDataSourceProtocol, localeDataSource: LocaleDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
        self.localeDataSource = localeDataSource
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
        localeDataSource.getFavorites()
            .map { records in
                records.map(Self.restaurant(from:))
            }
            .eraseToAnyPublisher()
    }

    func isFavorite(id: String) -> AnyPublisher<Bool, Error> {
        localeDataSource.isFavorite(id: id)
    }

    func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error> {
        localeDataSource.addFavorite(record(from: restaurant))
    }

    func removeFavorite(id: String) -> AnyPublisher<Void, Error> {
        localeDataSource.removeFavorite(id: id)
    }

    private func record(from restaurant: Restaurant) -> FavoriteRestaurantRecord {
        FavoriteRestaurantRecord(
            id: restaurant.id,
            name: restaurant.name,
            city: restaurant.city ?? "",
            rating: restaurant.rating,
            imageURL: restaurant.imageURL?.absoluteString ?? "",
            addedAt: Date()
        )
    }

    private static func restaurant(from record: FavoriteRestaurantRecord) -> Restaurant {
        let city = record.city.trimmingCharacters(in: .whitespacesAndNewlines)
        return Restaurant(
            id: record.id,
            name: record.name,
            city: city.isEmpty ? nil : city,
            rating: record.rating,
            imageURL: URL(string: record.imageURL)
        )
    }
}
