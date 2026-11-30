import Core
import Foundation

enum RestaurantMapper {
    private static let mediumImageHost = "https://restaurant-api.dicoding.dev/images/medium/"
    private static let largeImageHost = "https://restaurant-api.dicoding.dev/images/large/"

    static func mapResponsesToDomains(_ responses: [RestaurantResponse]) -> [Restaurant] {
        responses.map { response in
            Restaurant(
                id: response.id,
                name: displayName(response.name),
                city: response.city,
                rating: response.rating,
                imageURL: imageURL(pictureId: response.pictureId, host: mediumImageHost)
            )
        }
    }

    static func mapDetailResponseToDomain(_ response: RestaurantDetailItemResponse) -> RestaurantDetail {
        let reviews = response.customerReviews ?? []
        return RestaurantDetail(
            id: response.id,
            name: displayName(response.name),
            city: response.city,
            address: response.address,
            rating: response.rating,
            imageURL: imageURL(pictureId: response.pictureId, host: largeImageHost),
            listImageURL: imageURL(pictureId: response.pictureId, host: mediumImageHost),
            description: response.description,
            categories: names(in: response.categories),
            foods: names(in: response.menus?.foods),
            drinks: names(in: response.menus?.drinks),
            reviews: reviews.enumerated().map { index, review in
                RestaurantReview(
                    id: reviewID(index: index, review: review),
                    name: review.name ?? "",
                    review: review.review ?? "",
                    date: review.date ?? ""
                )
            }
        )
    }

    private static func displayName(_ name: String?) -> String {
        let trimmed = name?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return trimmed.isEmpty ? "Tanpa nama" : trimmed
    }

    private static func imageURL(pictureId: String?, host: String) -> URL? {
        guard let pictureId else {
            return nil
        }
        let trimmed = pictureId.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return nil
        }
        return URL(string: host + trimmed)
    }

    private static func names(in items: [CategoryResponse]?) -> [String] {
        (items ?? []).compactMap(\.name)
    }

    private static func names(in items: [MenuItemResponse]?) -> [String] {
        (items ?? []).compactMap(\.name)
    }

    private static func reviewID(index: Int, review: ReviewResponse) -> String {
        "\(index)-\(review.name ?? "")-\(review.review ?? "")-\(review.date ?? "")"
    }
}
