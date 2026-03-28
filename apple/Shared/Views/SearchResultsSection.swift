import SwiftUI

struct SearchResultsSection: View {
    let subscription: RouteSubscription

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("推荐航班")
                        .font(.headline)
                    Text("优先展示直飞与低价")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.textSecondary)
                }
                Spacer()
                Text(subscription.departureDateText)
                    .font(.footnote.weight(.semibold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(AppTheme.primary.opacity(0.1), in: Capsule())
            }

            ForEach(subscription.flightOptions) { flight in
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(flight.flightNo)
                            .font(.headline)
                            .foregroundStyle(AppTheme.textPrimary)
                        Text("\(flight.departureTime) -> \(flight.arrivalTime)")
                            .font(.subheadline)
                            .foregroundStyle(AppTheme.textSecondary)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 6) {
                        Text("¥\(NSDecimalNumber(decimal: flight.price).stringValue)")
                            .font(.title3.bold())
                            .foregroundStyle(AppTheme.textPrimary)
                        Text(flight.badge)
                            .font(.caption)
                            .foregroundStyle(flight.isDirect ? AppTheme.accent : AppTheme.textSecondary)
                    }
                }
                .padding(16)
                .background(AppTheme.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            }
        }
        .padding(20)
        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: AppTheme.cardShadow, radius: 18, y: 10)
    }
}
