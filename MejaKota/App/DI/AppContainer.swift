import Core
import Detail
import Favorite
import Home
import RealmSwift
import Swinject

final class AppContainer {
    static let shared = AppContainer()

    let container = Container()

    private init() {
        registerHome()
        registerDetail()
        registerFavorites()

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
                localeDataSource: required(resolver, LocaleDataSourceProtocol.self)
            )
        }
    }

    private func registerHome() {
        container.register(HomeRemoteDataSourceProtocol.self) { _ in
            HomeRemoteDataSource()
        }

        container.register(HomeRepositoryProtocol.self) { resolver in
            HomeRepository(
                remoteDataSource: required(resolver, HomeRemoteDataSourceProtocol.self)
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
    }

    private func registerDetail() {
        container.register(DetailRemoteDataSourceProtocol.self) { _ in
            DetailRemoteDataSource()
        }

        container.register(DetailRepositoryProtocol.self) { resolver in
            DetailRepository(
                remoteDataSource: required(resolver, DetailRemoteDataSourceProtocol.self)
            )
        }

        container.register(DetailUseCase.self) { resolver in
            DetailInteractor(
                repository: required(resolver, DetailRepositoryProtocol.self)
            )
        }

        container.register(DetailPresenter.self) { (resolver, restaurantID: String) in
            DetailPresenter(
                restaurantID: restaurantID,
                detailUseCase: required(resolver, DetailUseCase.self),
                favoriteUseCase: required(resolver, RestaurantFavoriteUseCase.self)
            )
        }
    }

    private func registerFavorites() {
        container.register(FavoriteInteractor.self) { resolver in
            FavoriteInteractor(
                repository: required(resolver, RestaurantRepositoryProtocol.self)
            )
        }

        container.register(FavoriteUseCase.self) { resolver in
            required(resolver, FavoriteInteractor.self)
        }

        container.register(RestaurantFavoriteUseCase.self) { resolver in
            required(resolver, FavoriteInteractor.self)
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
