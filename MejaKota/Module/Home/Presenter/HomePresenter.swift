import Combine
import Foundation

final class HomePresenter: ObservableObject {
    @Published private(set) var state: ViewState<[Restaurant]> = .loading

    private let homeUseCase: HomeUseCase
    private var cancellables = Set<AnyCancellable>()
    private let loadFailureMessage = "Restoran gagal dimuat. Periksa koneksi, lalu coba lagi."

    init(homeUseCase: HomeUseCase) {
        self.homeUseCase = homeUseCase
    }

    func load() {
        cancellables.removeAll()
        state = .loading
        homeUseCase.getRestaurants()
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
