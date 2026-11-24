import Swinject

// Registrations are filled in phase 6.
final class AppContainer {
    static let shared = AppContainer()

    let container = Container()

    private init() {}
}
