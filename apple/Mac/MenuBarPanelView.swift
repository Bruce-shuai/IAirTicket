import SwiftUI

struct MenuBarPanelView: View {
    private let subscription = PreviewFixtures.subscriptions.first!

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("iAirTicket")
                .font(.headline)

            Text(subscription.routeTitle)
                .font(.title3.bold())

            HStack {
                infoBlock(title: "当前价格", value: "¥\(NSDecimalNumber(decimal: subscription.latestPrice).stringValue)")
                infoBlock(title: "目标价格", value: "¥\(NSDecimalNumber(decimal: subscription.targetPrice).stringValue)")
            }

            Divider()

            ForEach(subscription.syncStatuses) { status in
                HStack {
                    Text(status.device.rawValue)
                    Spacer()
                    Text(status.health.rawValue)
                        .foregroundStyle(status.health == .synced ? AppTheme.accent : AppTheme.primary)
                }
                .font(.subheadline)
            }
        }
        .padding(18)
        .frame(width: 320)
    }

    private func infoBlock(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
