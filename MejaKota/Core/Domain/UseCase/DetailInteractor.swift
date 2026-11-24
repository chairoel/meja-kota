import Combine

protocol DetailUseCase {
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error>
}

final class DetailInteractor: DetailUseCase {
    private let repository: RestaurantRepositoryProtocol

    init(repository: RestaurantRepositoryProtocol) {
        self.repository = repository
    }

    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error> {
        repository.getRestaurant(id: id)
    }
}
