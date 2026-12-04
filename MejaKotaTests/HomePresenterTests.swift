import Combine
import Core
@testable import Home
import XCTest

final class HomePresenterTests: XCTestCase {
    func testWhitespaceQueryLoadsTheRestaurantList() {
        let restaurants = [
            Restaurant(id: "1", name: "Melting Pot", city: "Medan", rating: 4.2, imageURL: nil)
        ]
        let home = FakeHomeUseCase()
        home.restaurants = restaurants
        let search = FakeSearchUseCase()
        let presenter = HomePresenter(homeUseCase: home, searchUseCase: search)

        presenter.updateQuery(" \n ")
        waitUntilLoaded(presenter)

        guard case .loaded(let loaded) = presenter.state else {
            XCTFail("Expected the restaurant list.")
            return
        }
        XCTAssertEqual(loaded, restaurants)
        XCTAssertFalse(presenter.showsNoSearchMatch)
        XCTAssertEqual(home.callCount, 1)
        XCTAssertEqual(search.callCount, 0)

        presenter.load()
        waitUntilLoaded(presenter)

        XCTAssertEqual(home.callCount, 2)
        XCTAssertEqual(search.callCount, 0)
    }

    func testPaddedKeywordSearchesTheTrimmedWord() {
        let match = [
            Restaurant(id: "2", name: "Kafe Kita", city: "Gorontalo", rating: 4, imageURL: nil)
        ]
        let home = FakeHomeUseCase()
        let search = FakeSearchUseCase()
        search.restaurants = match
        let presenter = HomePresenter(homeUseCase: home, searchUseCase: search)

        presenter.updateQuery("  kafe  ")
        waitUntilLoaded(presenter)

        guard case .loaded(let loaded) = presenter.state else {
            XCTFail("Expected the search result.")
            return
        }
        XCTAssertEqual(loaded, match)
        XCTAssertFalse(presenter.showsNoSearchMatch)
        XCTAssertEqual(search.queries, ["kafe"])
        XCTAssertEqual(home.callCount, 0)
    }

    private func waitUntilLoaded(_ presenter: HomePresenter) {
        let loaded = expectation(description: "restaurants loaded")
        let cancellable = presenter.$state.sink { state in
            if case .loaded = state {
                loaded.fulfill()
            }
        }
        wait(for: [loaded], timeout: 2)
        cancellable.cancel()
    }
}

nonisolated final class FakeHomeUseCase: HomeUseCase {
    var restaurants: [Restaurant] = []
    private(set) var callCount = 0

    func getRestaurants() -> AnyPublisher<[Restaurant], Error> {
        callCount += 1
        return Just(restaurants)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}

nonisolated final class FakeSearchUseCase: SearchUseCase {
    var restaurants: [Restaurant] = []
    private(set) var queries: [String] = []

    var callCount: Int {
        queries.count
    }

    func search(query: String) -> AnyPublisher<[Restaurant], Error> {
        queries.append(query)
        return Just(restaurants)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
