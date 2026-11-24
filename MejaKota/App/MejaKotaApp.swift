import SwiftUI

@main struct MejaKotaApp: App {
    private let homePresenter = AppContainer.shared.makeHomePresenter()

    var body: some Scene {
        WindowGroup {
            HomeView(presenter: homePresenter)
        }
    }
}
