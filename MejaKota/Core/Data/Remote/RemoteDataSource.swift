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
        guard let url = URL(string: urlString) else {
            return Fail(error: RemoteDataError.invalidURL).eraseToAnyPublisher()
        }

        return AF.request(url, method: .get, parameters: parameters, encoding: URLEncoding.default)
            .validate(statusCode: 200..<300)
            .publishDecodable(type: Response.self)
            .tryMap { response in
                let decoded = try response.result.get()
                if decoded.error {
                    throw RemoteDataError.rejected
                }
                return decoded
            }
            .mapError { $0 as Error }
            .eraseToAnyPublisher()
    }
}
