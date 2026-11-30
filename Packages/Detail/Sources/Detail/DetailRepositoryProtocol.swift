import Combine
import Core

public protocol DetailRepositoryProtocol {
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error>
}
