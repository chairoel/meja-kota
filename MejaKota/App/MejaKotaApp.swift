import Swinject
import SwiftUI

@main struct MejaKotaApp: App {
    init() {
        TabBarPushHiding.install()
    }

    private let homePresenter = AppContainer.shared.makeHomePresenter()
    private let favoritePresenter = AppContainer.shared.makeFavoritePresenter()
    private let makeDetailPresenter: (String) -> DetailPresenter = { id in
        guard let presenter = AppContainer.shared.container.resolve(DetailPresenter.self, argument: id) else {
            fatalError("DetailPresenter is not registered.")
        }
        return presenter
    }

    var body: some Scene {
        WindowGroup {
            ContentView(
                homePresenter: homePresenter,
                favoritePresenter: favoritePresenter,
                makeDetailPresenter: makeDetailPresenter
            )
        }
    }
}
