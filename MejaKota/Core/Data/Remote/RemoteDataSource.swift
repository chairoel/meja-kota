import Alamofire
import Combine
import Foundation

nonisolated protocol APIEnvelope: Sendable {
    var error: Bool { get }
}

nonisolated enum RemoteDataError: Error {
    case invalidURL
    case rejected
}

final class RemoteDataSource {
    private let baseURL: String

    init(baseURL: String = "https://restaurant-api.dicoding.dev") {
        self.baseURL = baseURL
    }

    func getRestaurants() -> AnyPublisher<RestaurantsResponse, Error> {
        request("/list")
    }

    func searchRestaurants(query: String) -> AnyPublisher<RestaurantSearchResponse, Error> {
        request("/search", parameters: ["q": query])
    }

    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetailResponse, Error> {
        request("/detail/\(id)")
    }

    private func request<Response: Decodable & APIEnvelope & Sendable>(
        _ path: String,
        parameters: Parameters? = nil
    ) -> AnyPublisher<Response, Error> {
        let urlString = baseURL + path
        return Future { promise in
            guard let url = URL(string: urlString) else {
                promise(.failure(RemoteDataError.invalidURL))
                return
            }

            AF.request(url, method: .get, parameters: parameters, encoding: URLEncoding.default)
                .validate(statusCode: 200..<300)
                .responseDecodable(of: Response.self) { response in
                    switch response.result {
                    case let .success(decoded):
                        if decoded.error {
                            promise(.failure(RemoteDataError.rejected))
                        } else {
                            promise(.success(decoded))
                        }
                    case let .failure(error):
                        promise(.failure(error))
                    }
                }
        }
        .eraseToAnyPublisher()
    }
}
