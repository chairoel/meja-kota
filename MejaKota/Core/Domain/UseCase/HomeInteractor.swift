import Combine
import Core

protocol HomeUseCase {
    func getRestaurants() -> AnyPublisher<[Restaurant], Error>
}

final class HomeInteractor: HomeUseCase, UseCase {
    typealias Request = Void
    typealias Response = [Restaurant]

    private let repository: RestaurantRepositoryProtocol

    init(repository: RestaurantRepositoryProtocol) {
        self.repository = repository
    }

    func getRestaurants() -> AnyPublisher<[Restaurant], Error> {
        repository.getRestaurants()
    }

    func execute(request _: Void?) -> AnyPublisher<[Restaurant], Error> {
        getRestaurants()
    }
}
