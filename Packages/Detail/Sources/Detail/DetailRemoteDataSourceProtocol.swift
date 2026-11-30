import Combine

public protocol DetailRemoteDataSourceProtocol: AnyObject {
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetailResponse, Error>
}
