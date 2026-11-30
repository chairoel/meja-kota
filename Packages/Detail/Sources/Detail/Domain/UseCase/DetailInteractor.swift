import Combine
import Core

public final class DetailInteractor: DetailUseCase, UseCase {
    public typealias Request = String
    public typealias Response = RestaurantDetail

    private let repository: DetailRepositoryProtocol

    public init(repository: DetailRepositoryProtocol) {
        self.repository = repository
    }

    public func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error> {
        repository.getRestaurant(id: id)
    }

    public func execute(request: String?) -> AnyPublisher<RestaurantDetail, Error> {
        getRestaurant(id: request ?? "")
    }
}
