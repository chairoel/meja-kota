import Combine
import Core

protocol DetailUseCase {
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error>
}

final class DetailInteractor: DetailUseCase, UseCase {
    typealias Request = String
    typealias Response = RestaurantDetail

    private let repository: RestaurantRepositoryProtocol

    init(repository: RestaurantRepositoryProtocol) {
        self.repository = repository
    }

    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error> {
        repository.getRestaurant(id: id)
    }

    func execute(request: String?) -> AnyPublisher<RestaurantDetail, Error> {
        getRestaurant(id: request ?? "")
    }
}
