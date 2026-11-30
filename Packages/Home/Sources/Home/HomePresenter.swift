import Combine
import Core
import Dispatch

public final class HomePresenter: ObservableObject {
    @Published private(set) var state: ViewState<[Restaurant]> = .loading
    @Published private(set) var showsNoSearchMatch = false

    private let homeUseCase: HomeUseCase
    private let searchUseCase: SearchUseCase
    private let querySubject = PassthroughSubject<String, Never>()
    private var queryCancellables = Set<AnyCancellable>()
    private var requestCancellables = Set<AnyCancellable>()
    private var latestQuery = ""
    private let loadFailureMessage = "Restoran gagal dimuat. Periksa koneksi, lalu coba lagi."

    public init(homeUseCase: HomeUseCase, searchUseCase: SearchUseCase) {
        self.homeUseCase = homeUseCase
        self.searchUseCase = searchUseCase
        bindQuery()
    }

    func load() {
        fetch(query: latestQuery)
    }

    func loadIfNeeded() {
        guard case .loading = state else {
            return
        }
        load()
    }

    func updateQuery(_ query: String) {
        querySubject.send(query)
    }

    private func bindQuery() {
        querySubject
            .debounce(for: .milliseconds(400), scheduler: DispatchQueue.main)
            .removeDuplicates()
            .sink { [weak self] query in
                self?.fetch(query: query)
            }
            .store(in: &queryCancellables)
    }

    private func fetch(query: String) {
        requestCancellables.removeAll()
        latestQuery = query
        state = .loading
        restaurants(for: query)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self, case .failure = completion else {
                    return
                }
                self.state = .failed(self.loadFailureMessage)
            } receiveValue: { [weak self] restaurants in
                guard let self else {
                    return
                }
                self.showsNoSearchMatch = !query.isEmpty && restaurants.isEmpty
                self.state = .loaded(restaurants)
            }
            .store(in: &requestCancellables)
    }

    private func restaurants(for query: String) -> AnyPublisher<[Restaurant], Error> {
        if query.isEmpty {
            return homeUseCase.getRestaurants()
        }
        return searchUseCase.search(query: query)
    }
}
