import Combine
import Core

public final class HomeRepository: HomeRepositoryProtocol {
    private let remoteDataSource: HomeRemoteDataSourceProtocol
    private let mapper: RestaurantListMapper

    public init(remoteDataSource: HomeRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
        self.mapper = RestaurantListMapper()
    }

    public func getRestaurants() -> AnyPublisher<[Restaurant], Error> {
        let mapper = mapper
        return remoteDataSource.getRestaurants()
            .map { response in
                response.restaurants.map { item in
                    mapper.transformEntityToDomain(
                        entity: mapper.transformResponseToEntity(response: item)
                    )
                }
            }
            .eraseToAnyPublisher()
    }

    public func searchRestaurants(query: String) -> AnyPublisher<[Restaurant], Error> {
        let mapper = mapper
        return remoteDataSource.searchRestaurants(query: query)
            .map { response in
                response.restaurants.map { item in
                    mapper.transformEntityToDomain(
                        entity: mapper.transformResponseToEntity(response: item)
                    )
                }
            }
            .eraseToAnyPublisher()
    }
}
