import SwiftUI

struct SubscriptionListView: View {
    let subscriptions: [RouteSubscription]
    let selectedID: UUID?
    let onSelect: (RouteSubscription) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("我的订阅")
                .font(.headline)
                .foregroundStyle(AppTheme.textPrimary)

            ForEach(subscriptions) { subscription in
                Button {
                    onSelect(subscription)
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(subscription.routeTitle)
                                .font(.subheadline.weight(.semibold))
                            Text("\(subscription.departureDateText) · 目标 ¥\(NSDecimalNumber(decimal: subscription.targetPrice).stringValue)")
                                .font(.caption)
                                .foregroundStyle(AppTheme.textSecondary)
                        }
                        Spacer()
                        Text("¥\(NSDecimalNumber(decimal: subscription.latestPrice).stringValue)")
                            .font(.subheadline.bold())
                            .foregroundStyle(AppTheme.textPrimary)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(background(for: subscription), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(20)
        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: AppTheme.cardShadow, radius: 18, y: 10)
    }

    private func background(for subscription: RouteSubscription) -> Color {
        selectedID == subscription.id ? AppTheme.primary.opacity(0.12) : AppTheme.primary.opacity(0.04)
    }
}
