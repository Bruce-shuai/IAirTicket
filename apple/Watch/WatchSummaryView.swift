import SwiftUI

struct WatchSummaryView: View {
    private let subscription = PreviewFixtures.subscriptions.first!

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(subscription.routeTitle)
                    .font(.headline)

                VStack(alignment: .leading, spacing: 4) {
                    Text("当前最低价")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    Text("¥\(NSDecimalNumber(decimal: subscription.lowestPrice).stringValue)")
                        .font(.title3.bold())
                        .foregroundStyle(.green)
                }

                Text("提醒状态")
                    .font(.caption2)
                    .foregroundStyle(.secondary)

                ForEach(subscription.syncStatuses.filter { $0.device == .appleWatch }) { status in
                    Text(status.detail)
                        .font(.footnote)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
