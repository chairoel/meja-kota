import Combine
import Core

public final class DetailRepository: DetailRepositoryProtocol {
    private let remoteDataSource: DetailRemoteDataSourceProtocol
    private let mapper: RestaurantDetailMapper

    public init(remoteDataSource: DetailRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
        self.mapper = RestaurantDetailMapper()
    }

    public func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error> {
        let mapper = mapper
        return remoteDataSource.getRestaurant(id: id)
            .map { response in
                mapper.transformEntityToDomain(
                    entity: mapper.transformResponseToEntity(response: response.restaurant)
                )
            }
            .eraseToAnyPublisher()
    }
}
