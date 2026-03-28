import Foundation

@MainActor
final class HomeDashboardViewModel: ObservableObject {
    @Published var subscriptions: [RouteSubscription] = []
    @Published var selectedSubscription: RouteSubscription?
    @Published var isLoading = false

    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = MockAPIClient()) {
        self.apiClient = apiClient
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let loaded = try await apiClient.fetchSubscriptions()
            subscriptions = loaded
            selectedSubscription = loaded.first
        } catch {
            subscriptions = PreviewFixtures.subscriptions
            selectedSubscription = PreviewFixtures.subscriptions.first
        }
    }
}
