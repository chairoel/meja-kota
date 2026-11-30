import Combine
import Core
import Foundation

public final class SearchInteractor: SearchUseCase, UseCase {
    public typealias Request = String
    public typealias Response = [Restaurant]

    private let repository: HomeRepositoryProtocol

    public init(repository: HomeRepositoryProtocol) {
        self.repository = repository
    }

    public func search(query: String) -> AnyPublisher<[Restaurant], Error> {
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmedQuery.isEmpty {
            return Just([])
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        return repository.searchRestaurants(query: trimmedQuery)
    }

    public func execute(request: String?) -> AnyPublisher<[Restaurant], Error> {
        search(query: request ?? "")
    }
}
