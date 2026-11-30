import Combine
import Core
import Home

final class FakeHomeRepository: HomeRepositoryProtocol {
    var restaurantsResult: Result<[Restaurant], Error> = .success([])
    var searchResult: Result<[Restaurant], Error> = .success([])

    private(set) var searchCallCount = 0
    private(set) var lastSearchQuery: String?

    func getRestaurants() -> AnyPublisher<[Restaurant], Error> {
        publisher(for: restaurantsResult)
    }

    func searchRestaurants(query: String) -> AnyPublisher<[Restaurant], Error> {
        searchCallCount += 1
        lastSearchQuery = query
        return publisher(for: searchResult)
    }

    private func publisher<T>(for result: Result<T, Error>) -> AnyPublisher<T, Error> {
        switch result {
        case .success(let value):
            return Just(value)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        case .failure(let error):
            return Fail(error: error).eraseToAnyPublisher()
        }
    }
}
