import Common
import Core
import SwiftUI

public struct FavoriteView<Destination: View>: View {
    @ObservedObject private var presenter: FavoritePresenter
    private let makeDestination: (String) -> Destination

    public init(
        presenter: FavoritePresenter,
        makeDestination: @escaping (String) -> Destination
    ) {
        self.presenter = presenter
        self.makeDestination = makeDestination
    }

    public var body: some View {
        NavigationStack {
            content
                .navigationTitle("Favorit")
                .navigationDestination(for: String.self) { id in
                    makeDestination(id)
                        .onDisappear {
                            presenter.load()
                        }
                }
        }
        .onAppear {
            presenter.load()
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
                    Text("Belum ada restoran favorit.")
                }
            } else {
                List(restaurants) { restaurant in
                    NavigationLink(value: restaurant.id) {
                        RestaurantRow(restaurant: restaurant)
                    }
                    .swipeActions(edge: .trailing) {
                        Button("Hapus", role: .destructive) {
                            presenter.remove(id: restaurant.id)
                        }
                    }
                    .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                }
            }
        }
    }
}
