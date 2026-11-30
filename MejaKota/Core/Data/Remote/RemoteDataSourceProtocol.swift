import Combine

nonisolated protocol RemoteDataSourceProtocol: AnyObject {
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetailResponse, Error>
}
