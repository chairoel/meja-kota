import Detail
import Favorite
import Home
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
            HomeView(presenter: homePresenter) { id in
                DetailView(presenter: makeDetailPresenter(id))
            }
            .tabItem {
                Label("Beranda", systemImage: "house")
            }

            FavoriteView(presenter: favoritePresenter) { id in
                DetailView(presenter: makeDetailPresenter(id))
            }
            .tabItem {
                Label("Favorit", systemImage: "heart")
            }

            AboutView()
                .tabItem {
                    Label("Tentang", systemImage: "person")
                }
        }
        .tint(Color("AccentColor"))
    }
}
