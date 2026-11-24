import Combine
import XCTest
@testable import MejaKota

final class SearchInteractorTests: XCTestCase {
    func testSearchTrimsWhitespaceBeforeCallingRepository() {
        let repository = FakeRestaurantRepository()
        repository.searchResult = .success([])
        let interactor = SearchInteractor(repository: repository)

        let result = waitFor(interactor.search(query: "  kafe  "))

        guard case .success = result else {
            XCTFail("Expected an empty search result.")
            return
        }
        XCTAssertEqual(repository.lastSearchQuery, "kafe")
        XCTAssertEqual(repository.searchCallCount, 1)
    }

    func testSearchWithEmptyQueryReturnsEmptyWithoutCallingRepository() {
        let repository = FakeRestaurantRepository()
        let interactor = SearchInteractor(repository: repository)

        let result = waitFor(interactor.search(query: ""))

        guard case .success(let restaurants) = result else {
            XCTFail("Expected an empty list.")
            return
        }
        XCTAssertTrue(restaurants.isEmpty)
        XCTAssertEqual(repository.searchCallCount, 0)
        XCTAssertNil(repository.lastSearchQuery)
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
