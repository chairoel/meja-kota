import Combine

public protocol HomeRemoteDataSourceProtocol: AnyObject {
    func getRestaurants() -> AnyPublisher<RestaurantsResponse, Error>
    func searchRestaurants(query: String) -> AnyPublisher<RestaurantSearchResponse, Error>
}
