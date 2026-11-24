import Swinject
import SwiftUI

@main struct MejaKotaApp: App {
    private let homePresenter = AppContainer.shared.makeHomePresenter()
    private let makeDetailPresenter: (String) -> DetailPresenter = { id in
        guard let presenter = AppContainer.shared.container.resolve(DetailPresenter.self, argument: id) else {
            fatalError("DetailPresenter is not registered.")
        }
        return presenter
    }

    var body: some Scene {
        WindowGroup {
            HomeView(
                presenter: homePresenter,
                makeDetailPresenter: makeDetailPresenter
            )
        }
    }
}
