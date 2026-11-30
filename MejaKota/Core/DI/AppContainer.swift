import Home
import RealmSwift
import Swinject

final class AppContainer {
    static let shared = AppContainer()

    let container = Container()

    private init() {
        container.register(RemoteDataSourceProtocol.self) { _ in
            RemoteDataSource()
        }

        container.register(HomeRemoteDataSourceProtocol.self) { _ in
            HomeRemoteDataSource()
        }

        container.register(HomeRepositoryProtocol.self) { resolver in
            HomeRepository(
                remoteDataSource: required(resolver, HomeRemoteDataSourceProtocol.self)
            )
        }

        container.register(Realm.Configuration.self) { _ in
            Realm.Configuration(
                schemaVersion: 1,
                objectTypes: [FavoriteRestaurantObject.self]
            )
        }

        container.register(LocaleDataSourceProtocol.self) { resolver in
            LocaleDataSource(
                configuration: required(resolver, Realm.Configuration.self)
            )
        }

        container.register(RestaurantRepositoryProtocol.self) { resolver in
            RestaurantRepository(
                remoteDataSource: required(resolver, RemoteDataSourceProtocol.self),
                localeDataSource: required(resolver, LocaleDataSourceProtocol.self)
            )
        }

        container.register(HomeUseCase.self) { resolver in
            HomeInteractor(
                repository: required(resolver, HomeRepositoryProtocol.self)
            )
        }

        container.register(SearchUseCase.self) { resolver in
            SearchInteractor(
                repository: required(resolver, HomeRepositoryProtocol.self)
            )
        }

        container.register(HomePresenter.self) { resolver in
            HomePresenter(
                homeUseCase: required(resolver, HomeUseCase.self),
                searchUseCase: required(resolver, SearchUseCase.self)
            )
        }

        registerFavorites()

        container.register(DetailUseCase.self) { resolver in
            DetailInteractor(
                repository: required(resolver, RestaurantRepositoryProtocol.self)
            )
        }

        container.register(DetailPresenter.self) { (resolver, restaurantID: String) in
            DetailPresenter(
                restaurantID: restaurantID,
                detailUseCase: required(resolver, DetailUseCase.self),
                favoriteUseCase: required(resolver, FavoriteUseCase.self)
            )
        }
    }

    private func registerFavorites() {
        container.register(FavoriteUseCase.self) { resolver in
            FavoriteInteractor(
                repository: required(resolver, RestaurantRepositoryProtocol.self)
            )
        }

        container.register(FavoritePresenter.self) { resolver in
            FavoritePresenter(
                favoriteUseCase: required(resolver, FavoriteUseCase.self)
            )
        }
    }

    func makeHomePresenter() -> HomePresenter {
        guard let presenter = container.resolve(HomePresenter.self) else {
            fatalError("HomePresenter is not registered.")
        }
        return presenter
    }

    func makeFavoritePresenter() -> FavoritePresenter {
        guard let presenter = container.resolve(FavoritePresenter.self) else {
            fatalError("FavoritePresenter is not registered.")
        }
        return presenter
    }
}

private func required<Service>(_ resolver: Resolver, _ serviceType: Service.Type) -> Service {
    guard let service = resolver.resolve(serviceType) else {
        fatalError("Missing registration for \(serviceType).")
    }
    return service
}
