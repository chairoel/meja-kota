import Common
import Core
import SwiftUI

struct RestaurantRow: View {
    private let restaurant: Restaurant

    init(restaurant: Restaurant) {
        self.restaurant = restaurant
    }

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            restaurantImage
            VStack(alignment: .leading, spacing: 12) {
                Text(restaurant.name)
                    .font(.headline)
                    .fixedSize(horizontal: false, vertical: true)
                Text(cityText)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                ratingLabel
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .accessibilityElement(children: .combine)
    }

    private var restaurantImage: some View {
        AsyncImage(url: restaurant.imageURL) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            default:
                ZStack {
                    Color(.tertiarySystemFill)
                    Image(systemName: "photo")
                        .imageScale(.large)
                        .foregroundStyle(.secondary)
                        .accessibilityHidden(true)
                }
            }
        }
        .frame(width: 96, height: 96)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .fixedSize(horizontal: true, vertical: true)
    }

    private var cityText: String {
        guard let city = restaurant.city?.trimmingCharacters(in: .whitespacesAndNewlines),
              !city.isEmpty else {
            return CommonText.cityUnavailable.localized()
        }
        return city
    }

    @ViewBuilder
    private var ratingLabel: some View {
        if let rating = restaurant.rating {
            HStack(spacing: 8) {
                Image(systemName: "star.fill")
                Text(ratingText(rating))
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
        } else {
            Text(CommonText.ratingUnavailable.localized())
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private func ratingText(_ rating: Double) -> String {
        rating.formatted(
            .number
                .precision(.fractionLength(1))
                .locale(Locale(identifier: "id_ID"))
        )
    }
}
