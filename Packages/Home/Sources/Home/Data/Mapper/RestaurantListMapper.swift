import Core
import Foundation

struct RestaurantListMapper: Mapper {
    private let mediumImageHost = "https://restaurant-api.dicoding.dev/images/medium/"

    func transformResponseToEntity(response: RestaurantResponse) -> RestaurantListItem {
        RestaurantListItem(
            id: response.id,
            name: response.name,
            pictureId: response.pictureId,
            city: response.city,
            rating: response.rating
        )
    }

    func transformEntityToDomain(entity: RestaurantListItem) -> Restaurant {
        Restaurant(
            id: entity.id,
            name: displayName(entity.name),
            city: entity.city,
            rating: entity.rating,
            imageURL: imageURL(pictureId: entity.pictureId)
        )
    }

    private func displayName(_ name: String?) -> String {
        let trimmed = name?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return trimmed.isEmpty ? "Tanpa nama" : trimmed
    }

    private func imageURL(pictureId: String?) -> URL? {
        guard let pictureId else {
            return nil
        }
        let trimmed = pictureId.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return nil
        }
        return URL(string: mediumImageHost + trimmed)
    }
}
