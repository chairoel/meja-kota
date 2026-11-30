import Combine
import Core
import Detail

final class FakeDetailRepository: DetailRepositoryProtocol {
    var detailResult: Result<RestaurantDetail, Error> = .failure(FakeRestaurantError.loadFailed)

    private(set) var lastDetailID: String?

    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error> {
        lastDetailID = id
        switch detailResult {
        case .success(let value):
            return Just(value)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        case .failure(let error):
            return Fail(error: error).eraseToAnyPublisher()
        }
    }
}
