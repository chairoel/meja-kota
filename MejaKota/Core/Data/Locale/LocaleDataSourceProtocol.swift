import Combine

nonisolated protocol LocaleDataSourceProtocol: AnyObject {
    func getFavorites() -> AnyPublisher<[FavoriteRestaurantRecord], Error>
    func isFavorite(id: String) -> AnyPublisher<Bool, Error>
    func addFavorite(_ record: FavoriteRestaurantRecord) -> AnyPublisher<Void, Error>
    func removeFavorite(id: String) -> AnyPublisher<Void, Error>
}
