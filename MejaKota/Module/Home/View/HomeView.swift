import SwiftUI

struct HomeView: View {
    @ObservedObject private var presenter: HomePresenter
    @State private var query = ""
    private let makeDetailPresenter: (String) -> DetailPresenter

    init(
        presenter: HomePresenter,
        makeDetailPresenter: @escaping (String) -> DetailPresenter
    ) {
        self.presenter = presenter
        self.makeDetailPresenter = makeDetailPresenter
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Meja Kota")
                .searchable(text: $query, prompt: "Cari restoran")
                .onChange(of: query) { _, newValue in
                    presenter.updateQuery(newValue)
                }
                .navigationDestination(for: String.self) { id in
                    DetailView(presenter: makeDetailPresenter(id))
                }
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

    private func statusContent<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(16)
    }
}
