import Combine
import Foundation

final class DetailPresenter: ObservableObject {
    @Published private(set) var state: ViewState<RestaurantDetail> = .loading

    private let restaurantID: String
    private let detailUseCase: DetailUseCase
    private var cancellables = Set<AnyCancellable>()
    private let loadFailureMessage = "Detail restoran gagal dimuat. Periksa koneksi, lalu coba lagi."

    init(restaurantID: String, detailUseCase: DetailUseCase) {
        self.restaurantID = restaurantID
        self.detailUseCase = detailUseCase
    }

    func load() {
        cancellables.removeAll()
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
            .store(in: &cancellables)
    }
}
