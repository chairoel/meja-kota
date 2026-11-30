import Combine
import Core

public protocol HomeUseCase {
    func getRestaurants() -> AnyPublisher<[Restaurant], Error>
}
