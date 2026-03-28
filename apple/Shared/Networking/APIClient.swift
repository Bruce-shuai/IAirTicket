import Foundation

protocol APIClientProtocol {
    func fetchSubscriptions() async throws -> [RouteSubscription]
}

struct MockAPIClient: APIClientProtocol {
    func fetchSubscriptions() async throws -> [RouteSubscription] {
        PreviewFixtures.subscriptions
    }
}
