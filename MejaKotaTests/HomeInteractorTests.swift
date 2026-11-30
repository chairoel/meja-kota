import Combine
import Core
import XCTest
@testable import MejaKota

final class HomeInteractorTests: XCTestCase {
    func testGetRestaurantsEmitsBothRestaurants() {
        let expected = [
            Restaurant(id: "1", name: "Melting Pot", city: "Medan", rating: 4.2, imageURL: nil),
            Restaurant(id: "2", name: "Kafe Kita", city: "Gorontalo", rating: 5, imageURL: nil)
        ]
        let repository = FakeRestaurantRepository()
        repository.restaurantsResult = .success(expected)
        let interactor = HomeInteractor(repository: repository)

        let result = waitFor(interactor.getRestaurants())

        guard case .success(let restaurants) = result else {
            XCTFail("Expected two restaurants.")
            return
        }
        XCTAssertEqual(restaurants, expected)
    }

    func testGetRestaurantsForwardsFailure() {
        let repository = FakeRestaurantRepository()
        repository.restaurantsResult = .failure(FakeRestaurantError.loadFailed)
        let interactor = HomeInteractor(repository: repository)

        let result = waitFor(interactor.getRestaurants())

        guard case .failure(let error) = result else {
            XCTFail("Expected the repository error.")
            return
        }
        XCTAssertEqual(error as? FakeRestaurantError, .loadFailed)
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
