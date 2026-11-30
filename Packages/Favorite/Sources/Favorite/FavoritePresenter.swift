import Combine
import Common
import Core
import Dispatch

public final class FavoritePresenter: ObservableObject {
    @Published private(set) var state: ViewState<[Restaurant]> = .loading

    private let favoriteUseCase: FavoriteUseCase
    private var cancellables = Set<AnyCancellable>()
    private let loadFailureMessage = CommonText.favoriteLoadFailed.localized()
    private let removeFailureMessage = CommonText.favoriteRemoveFailed.localized()

    public init(favoriteUseCase: FavoriteUseCase) {
        self.favoriteUseCase = favoriteUseCase
    }

    func load() {
        cancellables.removeAll()
        state = .loading
        favoriteUseCase.getFavorites()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self else {
                    return
                }
                guard case .failure = completion else {
                    return
                }
                self.state = .failed(self.loadFailureMessage)
            } receiveValue: { [weak self] restaurants in
                self?.state = .loaded(restaurants)
            }
            .store(in: &cancellables)
    }

    func remove(id: String) {
        favoriteUseCase.removeFavorite(id: id)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self, case .failure = completion else {
                    return
                }
                self.state = .failed(self.removeFailureMessage)
            } receiveValue: { [weak self] _ in
                guard let self, case .loaded(let restaurants) = self.state else {
                    return
                }
                self.state = .loaded(restaurants.filter { $0.id != id })
            }
            .store(in: &cancellables)
    }
}
