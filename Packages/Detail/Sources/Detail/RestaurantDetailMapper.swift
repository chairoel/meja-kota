import Core
import Foundation

struct RestaurantDetailMapper: Mapper {
    private let mediumImageHost = "https://restaurant-api.dicoding.dev/images/medium/"
    private let largeImageHost = "https://restaurant-api.dicoding.dev/images/large/"

    func transformResponseToEntity(response: RestaurantDetailItemResponse) -> RestaurantDetailItem {
        RestaurantDetailItem(
            id: response.id,
            name: response.name,
            description: response.description,
            city: response.city,
            address: response.address,
            pictureId: response.pictureId,
            categories: (response.categories ?? []).map(\.name),
            foods: (response.menus?.foods ?? []).map(\.name),
            drinks: (response.menus?.drinks ?? []).map(\.name),
            rating: response.rating,
            reviews: (response.customerReviews ?? []).map { review in
                RestaurantDetailReview(name: review.name, review: review.review, date: review.date)
            }
        )
    }

    func transformEntityToDomain(entity: RestaurantDetailItem) -> RestaurantDetail {
        RestaurantDetail(
            id: entity.id,
            name: displayName(entity.name),
            city: entity.city,
            address: entity.address,
            rating: entity.rating,
            imageURL: imageURL(pictureId: entity.pictureId, host: largeImageHost),
            listImageURL: imageURL(pictureId: entity.pictureId, host: mediumImageHost),
            description: entity.description,
            categories: names(in: entity.categories),
            foods: names(in: entity.foods),
            drinks: names(in: entity.drinks),
            reviews: entity.reviews.enumerated().map { index, review in
                RestaurantReview(
                    id: reviewID(index: index, review: review),
                    name: review.name ?? "",
                    review: review.review ?? "",
                    date: review.date ?? ""
                )
            }
        )
    }

    private func displayName(_ name: String?) -> String {
        let trimmed = name?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return trimmed.isEmpty ? "Tanpa nama" : trimmed
    }

    private func imageURL(pictureId: String?, host: String) -> URL? {
        guard let pictureId else {
            return nil
        }
        let trimmed = pictureId.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return nil
        }
        return URL(string: host + trimmed)
    }

    private func names(in items: [String?]) -> [String] {
        items.compactMap { $0 }
    }

    private func reviewID(index: Int, review: RestaurantDetailReview) -> String {
        "\(index)-\(review.name ?? "")-\(review.review ?? "")-\(review.date ?? "")"
    }
}
