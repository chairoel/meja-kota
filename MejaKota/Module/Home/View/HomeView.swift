import SwiftUI

struct HomeView: View {
    @ObservedObject private var presenter: HomePresenter

    init(presenter: HomePresenter) {
        self.presenter = presenter
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Meja Kota")
        }
        .task {
            presenter.load()
        }
    }

    @ViewBuilder
    private var content: some View {
        switch presenter.state {
        case .loading:
            statusContent {
                VStack(spacing: 12) {
                    ProgressView()
                    Text("Memuat restoran...")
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
        case .loaded(let restaurants):
            if restaurants.isEmpty {
                statusContent {
                    Text("Tidak ada restoran.")
                }
            } else {
                List(restaurants) { restaurant in
                    RestaurantRow(restaurant: restaurant)
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                }
            }
        }
    }

    private func statusContent<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(16)
    }
}
