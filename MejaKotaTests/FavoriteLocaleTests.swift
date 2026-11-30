import Combine
import Core
import Foundation
import RealmSwift
import XCTest
@testable import MejaKota

final class FavoriteLocaleTests: XCTestCase {
    private var repository: RestaurantRepository!

    override func setUp() {
        super.setUp()
        let configuration = Realm.Configuration(
            inMemoryIdentifier: UUID().uuidString,
            objectTypes: [FavoriteRestaurantObject.self]
        )
        repository = RestaurantRepository(
            remoteDataSource: RemoteDataSource(),
            localeDataSource: LocaleDataSource(configuration: configuration)
        )
    }

    func testAddReadAndRemoveFavoriteInMemory() {
        let older = Restaurant(
            id: "older-cafe",
            name: "Kafe Kita",
            city: nil,
            rating: nil,
            imageURL: nil
        )
        let newer = Restaurant(
            id: "rqdv5juczeskfw1e867",
            name: "Melting Pot",
            city: "Medan",
            rating: 4.2,
            imageURL: URL(string: "https://restaurant-api.dicoding.dev/images/medium/14")
        )

        XCTAssertTrue(save(older))
        Thread.sleep(forTimeInterval: 0.05)
        XCTAssertTrue(save(newer))
        XCTAssertTrue(save(newer))
        XCTAssertEqual(favorites(), [newer, older])
        XCTAssertEqual(favoriteFlag(id: newer.id), true)

        XCTAssertTrue(remove(id: newer.id))
        XCTAssertTrue(remove(id: newer.id))
        XCTAssertEqual(favorites(), [older])
        XCTAssertEqual(favoriteFlag(id: newer.id), false)
    }

    private func save(_ restaurant: Restaurant) -> Bool {
        guard case .success = waitFor(repository.addFavorite(restaurant)) else {
            return false
        }
        return true
    }

    private func remove(id: String) -> Bool {
        guard case .success = waitFor(repository.removeFavorite(id: id)) else {
            return false
        }
        return true
    }

    private func favorites() -> [Restaurant] {
        guard case .success(let restaurants) = waitFor(repository.getFavorites()) else {
            return []
        }
        return restaurants
    }

    private func favoriteFlag(id: String) -> Bool? {
        guard case .success(let isFavorite) = waitFor(repository.isFavorite(id: id)) else {
            return nil
        }
        return isFavorite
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
        wait(for: [finished], timeout: 2)
        cancellable.cancel()
        return output
    }
}
