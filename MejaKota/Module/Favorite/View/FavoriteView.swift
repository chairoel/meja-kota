import SwiftUI

struct FavoriteView: View {
    @ObservedObject private var presenter: FavoritePresenter
    private let makeDetailPresenter: (String) -> DetailPresenter

    init(
        presenter: FavoritePresenter,
        makeDetailPresenter: @escaping (String) -> DetailPresenter
    ) {
        self.presenter = presenter
        self.makeDetailPresenter = makeDetailPresenter
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Favorit")
                .navigationDestination(for: String.self) { id in
                    DetailView(presenter: makeDetailPresenter(id))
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

    private func statusContent<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(16)
    }
}
