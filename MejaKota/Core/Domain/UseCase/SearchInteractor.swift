import Combine
import Core
import Foundation

protocol SearchUseCase {
    func search(query: String) -> AnyPublisher<[Restaurant], Error>
}

final class SearchInteractor: SearchUseCase, UseCase {
    typealias Request = String
    typealias Response = [Restaurant]

    private let repository: RestaurantRepositoryProtocol

    init(repository: RestaurantRepositoryProtocol) {
        self.repository = repository
    }

    func search(query: String) -> AnyPublisher<[Restaurant], Error> {
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmedQuery.isEmpty {
            return Just([])
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        return repository.searchRestaurants(query: trimmedQuery)
    }

    func execute(request: String?) -> AnyPublisher<[Restaurant], Error> {
        search(query: request ?? "")
    }
}
