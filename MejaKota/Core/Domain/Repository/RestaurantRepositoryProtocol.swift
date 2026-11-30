import Combine
import Core

protocol RestaurantRepositoryProtocol {
    func getRestaurants() -> AnyPublisher<[Restaurant], Error>
    func searchRestaurants(query: String) -> AnyPublisher<[Restaurant], Error>
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error>
    func getFavorites() -> AnyPublisher<[Restaurant], Error>
    func isFavorite(id: String) -> AnyPublisher<Bool, Error>
    func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error>
    func removeFavorite(id: String) -> AnyPublisher<Void, Error>
}
