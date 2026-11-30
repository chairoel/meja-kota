import Combine
import Core

protocol FavoriteUseCase {
    func getFavorites() -> AnyPublisher<[Restaurant], Error>
    func isFavorite(id: String) -> AnyPublisher<Bool, Error>
    func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error>
    func removeFavorite(id: String) -> AnyPublisher<Void, Error>
}

final class FavoriteInteractor: FavoriteUseCase, RestaurantFavoriteUseCase, UseCase {
    typealias Request = Void
    typealias Response = [Restaurant]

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

    func execute(request _: Void?) -> AnyPublisher<[Restaurant], Error> {
        getFavorites()
    }
}
