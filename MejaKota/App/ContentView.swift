import SwiftUI

struct ContentView: View {
    private let homePresenter: HomePresenter
    private let favoritePresenter: FavoritePresenter
    private let makeDetailPresenter: (String) -> DetailPresenter

    init(
        homePresenter: HomePresenter,
        favoritePresenter: FavoritePresenter,
        makeDetailPresenter: @escaping (String) -> DetailPresenter
    ) {
        self.homePresenter = homePresenter
        self.favoritePresenter = favoritePresenter
        self.makeDetailPresenter = makeDetailPresenter
    }

    var body: some View {
        TabView {
            HomeView(
                presenter: homePresenter,
                makeDetailPresenter: makeDetailPresenter
            )
            .tabItem {
                Label("Beranda", systemImage: "house")
            }

            FavoriteView(
                presenter: favoritePresenter,
                makeDetailPresenter: makeDetailPresenter
            )
            .tabItem {
                Label("Favorit", systemImage: "heart")
            }

            AboutPlaceholder()
                .tabItem {
                    Label("Tentang", systemImage: "person")
                }
        }
    }
}

private struct AboutPlaceholder: View {
    var body: some View {
        NavigationStack {
            Text("Tentang")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(16)
                .navigationTitle("Tentang")
        }
    }
}
