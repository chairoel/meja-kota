import SwiftUI

struct HomeView: View {
    @ObservedObject private var presenter: HomePresenter

    init(presenter: HomePresenter) {
        self.presenter = presenter
    }

    var body: some View {
        Group {
            if let failureMessage = presenter.failureMessage {
                Text(failureMessage)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(16)
            } else {
                List {
                    ForEach(Array(presenter.names.enumerated()), id: \.offset) { _, name in
                        Text(name)
                    }
                }
            }
        }
        .task {
            presenter.load()
        }
    }
}
