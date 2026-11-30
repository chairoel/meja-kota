import Alamofire
import Combine
import Foundation

public final class DetailRemoteDataSource: DetailRemoteDataSourceProtocol {
    private let baseURL: String
    private let session: Session

    public convenience init(baseURL: String = "https://restaurant-api.dicoding.dev") {
        self.init(baseURL: baseURL, session: .default)
    }

    init(baseURL: String, session: Session) {
        self.baseURL = baseURL
        self.session = session
    }

    public func getRestaurant(id: String) -> AnyPublisher<RestaurantDetailResponse, Error> {
        request("/detail/\(id)")
    }

    private func request<Response: Decodable & APIEnvelope & Sendable>(
        _ path: String
    ) -> AnyPublisher<Response, Error> {
        let urlString = baseURL + path
        guard let url = URL(string: urlString) else {
            return Fail(error: DetailRemoteDataError.invalidURL).eraseToAnyPublisher()
        }

        return session.request(url, method: .get)
            .validate(statusCode: 200..<300)
            .publishDecodable(type: Response.self)
            .tryMap { response in
                let decoded = try response.result.get()
                if decoded.error {
                    throw DetailRemoteDataError.rejected
                }
                return decoded
            }
            .mapError { $0 as Error }
            .eraseToAnyPublisher()
    }
}
