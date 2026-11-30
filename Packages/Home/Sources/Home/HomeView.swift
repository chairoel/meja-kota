import Common
import Core
import SwiftUI

public struct HomeView<Destination: View>: View {
    @ObservedObject private var presenter: HomePresenter
    @State private var query = ""
    private let makeDestination: (String) -> Destination

    public init(
        presenter: HomePresenter,
        makeDestination: @escaping (String) -> Destination
    ) {
        self.presenter = presenter
        self.makeDestination = makeDestination
    }

    public var body: some View {
        NavigationStack {
            content
                .navigationTitle("Meja Kota")
                .searchable(text: $query, prompt: "Cari restoran")
                .onChange(of: query) { _, newValue in
                    presenter.updateQuery(newValue)
                }
                .navigationDestination(for: String.self) { id in
                    makeDestination(id)
                }
        }
        .task {
            presenter.loadIfNeeded()
        }
    }

    @ViewBuilder
    private var content: some View {
        switch presenter.state {
        case .loading:
            StatusContent {
                VStack(spacing: 12) {
                    ProgressView()
                    Text(CommonText.loadingRestaurants.localized())
                }
            }
        case .failed(let message):
            StatusContent {
                VStack(spacing: 12) {
                    Text(message)
                        .multilineTextAlignment(.center)
                    Button(CommonText.retry.localized()) {
                        presenter.load()
                    }
                }
            }
        case .loaded(let restaurants):
            if restaurants.isEmpty {
                StatusContent {
                    Text(emptyMessage)
                }
            } else {
                List(restaurants) { restaurant in
                    NavigationLink(value: restaurant.id) {
                        RestaurantRow(restaurant: restaurant)
                    }
                    .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                }
            }
        }
    }

    private var emptyMessage: String {
        presenter.showsNoSearchMatch
            ? "Tidak ada restoran untuk kata itu."
            : "Tidak ada restoran."
    }
}
