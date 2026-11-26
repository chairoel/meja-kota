import SwiftUI

struct DetailView: View {
    @StateObject private var presenter: DetailPresenter

    init(presenter: DetailPresenter) {
        _presenter = StateObject(wrappedValue: presenter)
    }

    var body: some View {
        content
            .navigationTitle(navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarVisibility(.hidden, for: .tabBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color(.systemBackground), for: .navigationBar)
            .toolbar {
                if case .loaded = presenter.state {
                    ToolbarItem(placement: .topBarTrailing) {
                        favoriteButton
                    }
                }
            }
            .task {
                presenter.load()
            }
    }

    private var favoriteButton: some View {
        Button {
            presenter.toggleFavorite()
        } label: {
            Image(systemName: presenter.isFavorite ? "heart.fill" : "heart")
                .font(.body)
                .imageScale(.large)
        }
        .accessibilityLabel(presenter.isFavorite ? "Hapus dari favorit" : "Tambah ke favorit")
    }

    @ViewBuilder
    private var content: some View {
        switch presenter.state {
        case .loading:
            statusContent {
                VStack(spacing: 12) {
                    ProgressView()
                    Text("Memuat detail...")
                }
            }
        case .failed(let message):
            statusContent {
                VStack(spacing: 12) {
                    Text(message)
                        .multilineTextAlignment(.center)
                    Button("Coba Lagi") {
                        presenter.load()
                    }
                }
            }
        case .loaded(let detail):
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    detailImage(url: detail.imageURL)
                    VStack(alignment: .leading, spacing: 12) {
                        Text(detail.name)
                            .font(.title2)
                        Text(displayText(detail.city, missing: "Kota belum tersedia"))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        ratingLabel(detail.rating)
                        textSection(
                            title: "Deskripsi",
                            value: displayText(detail.description, missing: "Deskripsi belum tersedia.")
                        )
                        textSection(
                            title: "Alamat",
                            value: displayText(detail.address, missing: "Alamat belum tersedia.")
                        )
                        textSection(title: "Kategori", value: categoryText(detail.categories))
                        nameList(title: "Makanan", names: detail.foods)
                        nameList(title: "Minuman", names: detail.drinks)
                        reviewList(detail.reviews)
                    }
                    .padding(16)
                }
            }
        }
    }

    private var navigationTitle: String {
        guard case .loaded(let detail) = presenter.state else {
            return ""
        }
        return detail.name
    }

    private func detailImage(url: URL?) -> some View {
        AsyncImage(url: url) { phase in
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
        .frame(maxWidth: .infinity)
        .frame(height: 240)
        .clipped()
    }

    private func textSection(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            Text(value)
        }
    }

    private func nameList(title: String, names: [String]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            ForEach(Array(names.enumerated()), id: \.offset) { _, name in
                Text(name)
            }
        }
    }

    private func reviewList(_ reviews: [RestaurantReview]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Ulasan")
                .font(.headline)
            ForEach(reviews) { review in
                VStack(alignment: .leading, spacing: 8) {
                    Text(review.name.isEmpty ? "Tanpa nama" : review.name)
                        .font(.headline)
                    Text(review.date)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(review.review)
                }
            }
        }
    }

    @ViewBuilder
    private func ratingLabel(_ rating: Double?) -> some View {
        if let rating {
            HStack(spacing: 8) {
                Image(systemName: "star.fill")
                    .accessibilityHidden(true)
                Text(ratingText(rating))
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
        } else {
            Text("Belum ada peringkat")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private func categoryText(_ categories: [String]) -> String {
        let names = categories
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        return names.isEmpty ? "Kategori belum tersedia." : names.joined(separator: ", ")
    }

    private func displayText(_ value: String?, missing: String) -> String {
        guard let value = value?.trimmingCharacters(in: .whitespacesAndNewlines),
              !value.isEmpty else {
            return missing
        }
        return value
    }

    private func ratingText(_ rating: Double) -> String {
        rating.formatted(
            .number
                .precision(.fractionLength(1))
                .locale(Locale(identifier: "id_ID"))
        )
    }

    private func statusContent<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(16)
    }
}
