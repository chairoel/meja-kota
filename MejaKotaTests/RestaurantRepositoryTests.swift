import Combine
import Core
import Home
import XCTest
@testable import MejaKota

final class RestaurantRepositoryTests: XCTestCase {
    func testGetRestaurantsMapsTheListResponse() {
        let remote = FakeHomeRemoteDataSource()
        remote.restaurantsResult = .success(
            RestaurantsResponse(
                error: false,
                restaurants: [
                    RestaurantResponse(
                        id: "rqdv5juczeskfw1e867",
                        name: "Melting Pot",
                        pictureId: "14",
                        city: "Medan",
                        rating: 4.2
                    )
                ]
            )
        )
        let repository = HomeRepository(remoteDataSource: remote)

        let result = waitFor(repository.getRestaurants())

        guard case .success(let restaurants) = result else {
            XCTFail("Expected the mapped restaurant list.")
            return
        }
        XCTAssertEqual(
            restaurants,
            [
                Restaurant(
                    id: "rqdv5juczeskfw1e867",
                    name: "Melting Pot",
                    city: "Medan",
                    rating: 4.2,
                    imageURL: URL(string: "https://restaurant-api.dicoding.dev/images/medium/14")
                )
            ]
        )
    }

    func testAddFavoriteThenReadItBack() {
        let restaurant = Restaurant(
            id: "rqdv5juczeskfw1e867",
            name: "Melting Pot",
            city: "Medan",
            rating: 4.2,
            imageURL: URL(string: "https://restaurant-api.dicoding.dev/images/medium/14")
        )
        let repository = RestaurantRepository(
            remoteDataSource: FakeDetailRemoteDataSource(),
            localeDataSource: FakeLocaleDataSource()
        )

        let added = waitFor(repository.addFavorite(restaurant))
        guard case .success = added else {
            XCTFail("Expected the favorite to be saved.")
            return
        }

        let stored = waitFor(repository.getFavorites())
        guard case .success(let favorites) = stored else {
            XCTFail("Expected the saved favorite.")
            return
        }
        XCTAssertEqual(favorites, [restaurant])
    }

    func testGetRestaurantKeepsLargeImageAndListImage() {
        let remote = FakeDetailRemoteDataSource()
        remote.detailResult = .success(
            RestaurantDetailResponse(
                error: false,
                restaurant: RestaurantDetailItemResponse(
                    id: "rqdv5juczeskfw1e867",
                    name: "Melting Pot",
                    description: nil,
                    city: "Medan",
                    address: nil,
                    pictureId: "14",
                    categories: nil,
                    menus: nil,
                    rating: 4.2,
                    customerReviews: nil
                )
            )
        )
        let repository = RestaurantRepository(
            remoteDataSource: remote,
            localeDataSource: FakeLocaleDataSource()
        )

        let result = waitFor(repository.getRestaurant(id: "rqdv5juczeskfw1e867"))

        guard case .success(let detail) = result else {
            XCTFail("Expected the mapped restaurant detail.")
            return
        }
        XCTAssertEqual(
            detail.imageURL,
            URL(string: "https://restaurant-api.dicoding.dev/images/large/14")
        )
        XCTAssertEqual(
            detail.listImageURL,
            URL(string: "https://restaurant-api.dicoding.dev/images/medium/14")
        )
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

private enum FakeRepositoryError: Error {
    case unused
}

private final class FakeHomeRemoteDataSource: HomeRemoteDataSourceProtocol {
    var restaurantsResult: Result<RestaurantsResponse, Error> = .success(
        RestaurantsResponse(error: false, restaurants: [])
    )

    func getRestaurants() -> AnyPublisher<RestaurantsResponse, Error> {
        publisher(for: restaurantsResult)
    }

    func searchRestaurants(query: String) -> AnyPublisher<RestaurantSearchResponse, Error> {
        Fail(error: FakeRepositoryError.unused).eraseToAnyPublisher()
    }

    private func publisher<T>(for result: Result<T, Error>) -> AnyPublisher<T, Error> {
        switch result {
        case .success(let value):
            return Just(value)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        case .failure(let error):
            return Fail(error: error).eraseToAnyPublisher()
        }
    }
}

private final class FakeDetailRemoteDataSource: RemoteDataSourceProtocol {
    var detailResult: Result<RestaurantDetailResponse, Error> = .failure(FakeRepositoryError.unused)

    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetailResponse, Error> {
        publisher(for: detailResult)
    }

    private func publisher<T>(for result: Result<T, Error>) -> AnyPublisher<T, Error> {
        switch result {
        case .success(let value):
            return Just(value)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        case .failure(let error):
            return Fail(error: error).eraseToAnyPublisher()
        }
    }
}

private final class FakeLocaleDataSource: LocaleDataSourceProtocol {
    private var records: [FavoriteRestaurantRecord] = []

    func getFavorites() -> AnyPublisher<[FavoriteRestaurantRecord], Error> {
        Just(records)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func isFavorite(id: String) -> AnyPublisher<Bool, Error> {
        let isStored = records.contains { $0.id == id }
        return Just(isStored)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func addFavorite(_ record: FavoriteRestaurantRecord) -> AnyPublisher<Void, Error> {
        records.removeAll { $0.id == record.id }
        records.append(record)
        return Just(())
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func removeFavorite(id: String) -> AnyPublisher<Void, Error> {
        records.removeAll { $0.id == id }
        return Just(())
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
