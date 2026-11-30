import Combine
import Core
import XCTest
@testable import MejaKota

final class DetailInteractorTests: XCTestCase {
    func testGetRestaurantRequestsTheGivenID() {
        let restaurantID = "rqdv5juczeskfw1e867"
        let repository = FakeRestaurantRepository()
        repository.detailResult = .success(
            RestaurantDetail(
                id: restaurantID,
                name: "Melting Pot",
                city: "Medan",
                address: "Jln. Pandeglang no 19",
                rating: 4.2,
                imageURL: nil,
                listImageURL: nil,
                description: "Lorem ipsum",
                categories: ["Italia"],
                foods: ["Paket rosemary"],
                drinks: ["Es krim"],
                reviews: []
            )
        )
        let interactor = DetailInteractor(repository: repository)

        let result = waitFor(interactor.getRestaurant(id: restaurantID))

        guard case .success(let detail) = result else {
            XCTFail("Expected the restaurant detail.")
            return
        }
        XCTAssertEqual(repository.lastDetailID, restaurantID)
        XCTAssertEqual(detail.id, restaurantID)
    }

    private func waitFor<T>(_ publisher: AnyPublisher<T, Error>) -> Result<T, Error>? {
        let finished = expectation(description: "publisher finished")
        var output: Result<T, Error>?
        let cancellable = publisher.sink { completion in
            if case .failure(let error) = completion {
                output = .failure(error)
            }
            finished.fulfill()
        } receiveValue: { value in
            output = .success(value)
        }
        wait(for: [finished], timeout: 1)
        cancellable.cancel()
        return output
    }
}
