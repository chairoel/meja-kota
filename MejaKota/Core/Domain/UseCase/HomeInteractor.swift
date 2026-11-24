import Combine

protocol HomeUseCase {
    func getRestaurants() -> AnyPublisher<[Restaurant], Error>
}

final class HomeInteractor: HomeUseCase {
    private let repository: RestaurantRepositoryProtocol

    init(repository: RestaurantRepositoryProtocol) {
        self.repository = repository
    }

    func getRestaurants() -> AnyPublisher<[Restaurant], Error> {
        repository.getRestaurants()
    }
}
