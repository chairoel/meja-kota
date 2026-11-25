import Combine
import Foundation

final class FavoritePresenter: ObservableObject {
    @Published private(set) var state: ViewState<[Restaurant]> = .loading

    private let favoriteUseCase: FavoriteUseCase
    private var cancellables = Set<AnyCancellable>()
    private let loadFailureMessage = "Favorit gagal dimuat. Coba lagi."

    init(favoriteUseCase: FavoriteUseCase) {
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
}
