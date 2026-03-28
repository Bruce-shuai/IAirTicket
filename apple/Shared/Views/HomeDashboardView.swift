import SwiftUI

struct HomeDashboardView: View {
    @StateObject private var viewModel = HomeDashboardViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    if let selected = viewModel.selectedSubscription {
                        heroCard(for: selected)
                        PriceTrendCard(subscription: selected)
                        SearchResultsSection(subscription: selected)
                        SyncStatusCard(statuses: selected.syncStatuses)
                    }

                    SubscriptionListView(
                        subscriptions: viewModel.subscriptions,
                        selectedID: viewModel.selectedSubscription?.id
                    ) { subscription in
                        viewModel.selectedSubscription = subscription
                    }
                }
                .padding(20)
            }
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("智能追踪")
            .task {
                guard viewModel.subscriptions.isEmpty else { return }
                await viewModel.load()
            }
        }
    }

    private func heroCard(for subscription: RouteSubscription) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(subscription.routeTitle)
                .font(.largeTitle.bold())
                .foregroundStyle(.white)

            Text("\(subscription.departureCity) -> \(subscription.arrivalCity)")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.78))

            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("当前最低价")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.72))
                    Text("¥\(NSDecimalNumber(decimal: subscription.lowestPrice).stringValue)")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 6) {
                    Text(subscription.departureDateText)
                        .font(.subheadline.weight(.semibold))
                    Text(subscription.cabinPreference.rawValue)
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(.white.opacity(0.18), in: Capsule())
                }
                .foregroundStyle(.white)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: [AppTheme.primary, Color(red: 0.17, green: 0.50, blue: 0.97)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 28, style: .continuous)
        )
        .shadow(color: AppTheme.primary.opacity(0.25), radius: 22, y: 12)
    }
}
