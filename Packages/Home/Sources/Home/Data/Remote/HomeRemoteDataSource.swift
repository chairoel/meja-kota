import Alamofire
import Combine
import Foundation

public final class HomeRemoteDataSource: HomeRemoteDataSourceProtocol {
    private let baseURL: String
    private let session: Session

    public convenience init(baseURL: String = "https://restaurant-api.dicoding.dev") {
        self.init(baseURL: baseURL, session: .default)
    }

    init(baseURL: String, session: Session) {
        self.baseURL = baseURL
        self.session = session
    }

    public func getRestaurants() -> AnyPublisher<RestaurantsResponse, Error> {
        request("/list")
    }

    public func searchRestaurants(query: String) -> AnyPublisher<RestaurantSearchResponse, Error> {
        request("/search", parameters: ["q": query])
    }

    private func request<Response: Decodable & APIEnvelope & Sendable>(
        _ path: String,
        parameters: Parameters? = nil
    ) -> AnyPublisher<Response, Error> {
        let urlString = baseURL + path
        guard let url = URL(string: urlString) else {
            return Fail(error: HomeRemoteDataError.invalidURL).eraseToAnyPublisher()
        }

        return session.request(url, method: .get, parameters: parameters, encoding: URLEncoding.default)
            .validate(statusCode: 200..<300)
            .publishDecodable(type: Response.self)
            .tryMap { response in
                let decoded = try response.result.get()
                if decoded.error {
                    throw HomeRemoteDataError.rejected
                }
                return decoded
            }
            .mapError { $0 as Error }
            .eraseToAnyPublisher()
    }
}
