import Combine
import Core
import XCTest
@testable import MejaKota

final class FavoriteInteractorTests: XCTestCase {
    func testAddThenReadThenRemove() {
        let restaurant = Restaurant(
            id: "rqdv5juczeskfw1e867",
            name: "Melting Pot",
            city: "Medan",
            rating: 4.2,
            imageURL: nil
        )
        let repository = FakeRestaurantRepository()
        let interactor = FavoriteInteractor(repository: repository)

        let before = waitFor(interactor.isFavorite(id: restaurant.id))
        guard case .success(let wasFavorite) = before else {
            XCTFail("Expected the favorite status before saving.")
            return
        }
        XCTAssertFalse(wasFavorite)

        let added = waitFor(interactor.addFavorite(restaurant))
        guard case .success = added else {
            XCTFail("Expected the favorite to be saved.")
            return
        }

        let whileStored = waitFor(interactor.isFavorite(id: restaurant.id))
        guard case .success(let isFavorite) = whileStored else {
            XCTFail("Expected the favorite status after saving.")
            return
        }
        XCTAssertTrue(isFavorite)

        let stored = waitFor(interactor.getFavorites())
        guard case .success(let favorites) = stored else {
            XCTFail("Expected the saved favorite.")
            return
        }
        XCTAssertEqual(favorites, [restaurant])

        let removed = waitFor(interactor.removeFavorite(id: restaurant.id))
        guard case .success = removed else {
            XCTFail("Expected the favorite to be removed.")
            return
        }

        let afterRemoval = waitFor(interactor.getFavorites())
        guard case .success(let remaining) = afterRemoval else {
            XCTFail("Expected an empty favorite list.")
            return
        }
        XCTAssertTrue(remaining.isEmpty)

        let afterStatus = waitFor(interactor.isFavorite(id: restaurant.id))
        guard case .success(let remainsFavorite) = afterStatus else {
            XCTFail("Expected the favorite status after removal.")
            return
        }
        XCTAssertFalse(remainsFavorite)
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
