import SwiftUI

struct PriceTrendCard: View {
    let subscription: RouteSubscription

    private var maxPrice: Double {
        subscription.trendPoints.map { NSDecimalNumber(decimal: $0.price).doubleValue }.max() ?? 1
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("价格趋势")
                .font(.headline)
                .foregroundStyle(AppTheme.textPrimary)

            HStack(alignment: .bottom, spacing: 10) {
                ForEach(subscription.trendPoints) { point in
                    let value = NSDecimalNumber(decimal: point.price).doubleValue
                    VStack(spacing: 8) {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(value == NSDecimalNumber(decimal: subscription.lowestPrice).doubleValue ? AppTheme.accent : AppTheme.primary.opacity(0.25))
                            .frame(width: 20, height: max(18, 110 * value / maxPrice))

                        Text(point.label)
                            .font(.caption2)
                            .foregroundStyle(AppTheme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }

            HStack {
                metricColumn(title: "最低价", value: subscription.lowestPrice)
                metricColumn(title: "均价", value: subscription.averagePrice)
                VStack(alignment: .leading, spacing: 6) {
                    Text("建议")
                        .font(.caption)
                        .foregroundStyle(AppTheme.textSecondary)
                    Text(subscription.recommendation)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.textPrimary)
                }
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: AppTheme.cardShadow, radius: 18, y: 10)
    }

    private func metricColumn(title: String, value: Decimal) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(AppTheme.textSecondary)
            Text(currency(value))
                .font(.title3.bold())
                .foregroundStyle(AppTheme.textPrimary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func currency(_ value: Decimal) -> String {
        let number = NSDecimalNumber(decimal: value)
        return "¥\(number.stringValue)"
    }
}
