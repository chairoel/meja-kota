import Combine
import Core

public final class HomeInteractor: HomeUseCase, UseCase {
    public typealias Request = Void
    public typealias Response = [Restaurant]

    private let repository: HomeRepositoryProtocol

    public init(repository: HomeRepositoryProtocol) {
        self.repository = repository
    }

    public func getRestaurants() -> AnyPublisher<[Restaurant], Error> {
        repository.getRestaurants()
    }

    public func execute(request _: Void?) -> AnyPublisher<[Restaurant], Error> {
        getRestaurants()
    }
}
