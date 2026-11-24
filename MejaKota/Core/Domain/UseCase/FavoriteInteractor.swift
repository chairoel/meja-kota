import Combine

protocol FavoriteUseCase {
    func getFavorites() -> AnyPublisher<[Restaurant], Error>
    func isFavorite(id: String) -> AnyPublisher<Bool, Error>
    func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error>
    func removeFavorite(id: String) -> AnyPublisher<Void, Error>
}

final class FavoriteInteractor: FavoriteUseCase {
    private let repository: RestaurantRepositoryProtocol

    init(repository: RestaurantRepositoryProtocol) {
        self.repository = repository
    }

    func getFavorites() -> AnyPublisher<[Restaurant], Error> {
        repository.getFavorites()
    }

    func isFavorite(id: String) -> AnyPublisher<Bool, Error> {
        repository.isFavorite(id: id)
    }

    func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error> {
        repository.addFavorite(restaurant)
    }

    func removeFavorite(id: String) -> AnyPublisher<Void, Error> {
        repository.removeFavorite(id: id)
    }
}
