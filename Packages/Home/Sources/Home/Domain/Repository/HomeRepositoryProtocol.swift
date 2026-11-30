import Combine
import Core

public protocol HomeRepositoryProtocol {
    func getRestaurants() -> AnyPublisher<[Restaurant], Error>
    func searchRestaurants(query: String) -> AnyPublisher<[Restaurant], Error>
}
