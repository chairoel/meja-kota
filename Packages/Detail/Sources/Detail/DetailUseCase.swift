import Combine
import Core

public protocol DetailUseCase {
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error>
}
