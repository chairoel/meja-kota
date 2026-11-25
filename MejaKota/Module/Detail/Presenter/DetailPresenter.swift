import Combine
import Foundation

final class DetailPresenter: ObservableObject {
    @Published private(set) var state: ViewState<RestaurantDetail> = .loading
    @Published private(set) var isFavorite = false

    private let restaurantID: String
    private let detailUseCase: DetailUseCase
    private let favoriteUseCase: FavoriteUseCase
    private var loadCancellables = Set<AnyCancellable>()
    private var favoriteCancellables = Set<AnyCancellable>()
    private var favoriteUpdateCancellables = Set<AnyCancellable>()
    private var isUpdatingFavorite = false
    private let loadFailureMessage = "Detail restoran gagal dimuat. Periksa koneksi, lalu coba lagi."

    init(
        restaurantID: String,
        detailUseCase: DetailUseCase,
        favoriteUseCase: FavoriteUseCase
    ) {
        self.restaurantID = restaurantID
        self.detailUseCase = detailUseCase
        self.favoriteUseCase = favoriteUseCase
    }

    func load() {
        loadCancellables.removeAll()
        state = .loading
        detailUseCase.getRestaurant(id: restaurantID)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self else {
                    return
                }
                guard case .failure = completion else {
                    return
                }
                self.state = .failed(self.loadFailureMessage)
            } receiveValue: { [weak self] detail in
                self?.state = .loaded(detail)
            }
            .store(in: &loadCancellables)
        refreshFavorite()
    }

    func toggleFavorite() {
        guard !isUpdatingFavorite, case .loaded(let detail) = state else {
            return
        }
        isUpdatingFavorite = true
        favoriteCancellables.removeAll()
        let shouldBeFavorite = !isFavorite
        let publisher = shouldBeFavorite
            ? favoriteUseCase.addFavorite(favoriteRestaurant(from: detail))
            : favoriteUseCase.removeFavorite(id: restaurantID)
        publisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self else {
                    return
                }
                self.isUpdatingFavorite = false
                guard case .failure = completion else {
                    return
                }
                self.refreshFavorite()
            } receiveValue: { [weak self] _ in
                self?.isFavorite = shouldBeFavorite
            }
            .store(in: &favoriteUpdateCancellables)
    }

    private func refreshFavorite() {
        favoriteCancellables.removeAll()
        favoriteUseCase.isFavorite(id: restaurantID)
            .receive(on: DispatchQueue.main)
            .sink { _ in
            } receiveValue: { [weak self] isFavorite in
                self?.isFavorite = isFavorite
            }
            .store(in: &favoriteCancellables)
    }

    private func favoriteRestaurant(from detail: RestaurantDetail) -> Restaurant {
        Restaurant(
            id: detail.id,
            name: detail.name,
            city: detail.city,
            rating: detail.rating,
            imageURL: mediumImageURL(from: detail.imageURL)
        )
    }

    private func mediumImageURL(from url: URL?) -> URL? {
        guard let url else {
            return nil
        }
        let medium = url.absoluteString.replacingOccurrences(
            of: "/images/large/",
            with: "/images/medium/"
        )
        return URL(string: medium)
    }
}
