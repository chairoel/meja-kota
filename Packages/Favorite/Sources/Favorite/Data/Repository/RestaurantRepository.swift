import Combine
import Core
import Foundation

public final class RestaurantRepository: RestaurantRepositoryProtocol {
    private let localeDataSource: LocaleDataSourceProtocol

    public init(localeDataSource: LocaleDataSourceProtocol) {
        self.localeDataSource = localeDataSource
    }

    public func getFavorites() -> AnyPublisher<[Restaurant], Error> {
        localeDataSource.getFavorites()
            .map { records in
                records.map(Self.restaurant(from:))
            }
            .eraseToAnyPublisher()
    }

    public func isFavorite(id: String) -> AnyPublisher<Bool, Error> {
        localeDataSource.isFavorite(id: id)
    }

    public func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error> {
        localeDataSource.addFavorite(record(from: restaurant))
    }

    public func removeFavorite(id: String) -> AnyPublisher<Void, Error> {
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
