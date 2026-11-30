import Combine
import Core

public protocol SearchUseCase {
    func search(query: String) -> AnyPublisher<[Restaurant], Error>
}
