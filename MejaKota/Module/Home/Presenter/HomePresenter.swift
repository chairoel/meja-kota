import Combine
import Foundation

final class HomePresenter: ObservableObject {
    @Published private(set) var names: [String] = []
    @Published private(set) var failureMessage: String?

    private let homeUseCase: HomeUseCase
    private var cancellables = Set<AnyCancellable>()
    private let loadFailureMessage = "Restoran gagal dimuat. Periksa koneksi, lalu coba lagi."

    init(homeUseCase: HomeUseCase) {
        self.homeUseCase = homeUseCase
    }

    func load() {
        cancellables.removeAll()
        failureMessage = nil
        homeUseCase.getRestaurants()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard case .failure = completion else {
                    return
                }
                self?.names = []
                self?.failureMessage = self?.loadFailureMessage
            } receiveValue: { [weak self] restaurants in
                self?.names = restaurants.map(\.name)
            }
            .store(in: &cancellables)
    }
}
