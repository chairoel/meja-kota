import Combine
import Common
import Core
import Dispatch
import Foundation

public final class HomePresenter: ObservableObject {
    @Published private(set) var state: ViewState<[Restaurant]> = .loading
    @Published private(set) var showsNoSearchMatch = false

    private let homeUseCase: HomeUseCase
    private let searchUseCase: SearchUseCase
    private let querySubject = PassthroughSubject<String, Never>()
    private var queryCancellables = Set<AnyCancellable>()
    private var requestCancellables = Set<AnyCancellable>()
    private var latestQuery = ""
    private let loadFailureMessage = CommonText.restaurantLoadFailed.localized()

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
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        requestCancellables.removeAll()
        latestQuery = trimmed
        state = .loading
        restaurants(for: trimmed)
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
                self.showsNoSearchMatch = !trimmed.isEmpty && restaurants.isEmpty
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
