import Combine

nonisolated protocol RemoteDataSourceProtocol: AnyObject {
    func getRestaurants() -> AnyPublisher<RestaurantsResponse, Error>
    func searchRestaurants(query: String) -> AnyPublisher<RestaurantSearchResponse, Error>
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetailResponse, Error>
}
