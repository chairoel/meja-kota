import Combine
import Core

public final class FavoriteInteractor: FavoriteUseCase, RestaurantFavoriteUseCase, UseCase {
    public typealias Request = Void
    public typealias Response = [Restaurant]

    private let repository: RestaurantRepositoryProtocol

    public init(repository: RestaurantRepositoryProtocol) {
        self.repository = repository
    }

    public func getFavorites() -> AnyPublisher<[Restaurant], Error> {
        repository.getFavorites()
    }

    public func isFavorite(id: String) -> AnyPublisher<Bool, Error> {
        repository.isFavorite(id: id)
    }

    public func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error> {
        repository.addFavorite(restaurant)
    }

    public func removeFavorite(id: String) -> AnyPublisher<Void, Error> {
        repository.removeFavorite(id: id)
    }

    public func execute(request _: Void?) -> AnyPublisher<[Restaurant], Error> {
        getFavorites()
    }
}
