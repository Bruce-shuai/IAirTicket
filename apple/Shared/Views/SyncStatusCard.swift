import SwiftUI

struct SyncStatusCard: View {
    let statuses: [SyncDeviceStatus]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("设备同步")
                .font(.headline)
                .foregroundStyle(AppTheme.textPrimary)

            ForEach(statuses) { status in
                HStack(spacing: 12) {
                    Circle()
                        .fill(color(for: status.health))
                        .frame(width: 10, height: 10)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(status.device.rawValue)
                            .font(.subheadline.weight(.semibold))
                        Text(status.detail)
                            .font(.caption)
                            .foregroundStyle(AppTheme.textSecondary)
                    }

                    Spacer()

                    Text(status.health.rawValue)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(color(for: status.health))
                }
            }
        }
        .padding(20)
        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: AppTheme.cardShadow, radius: 18, y: 10)
    }

    private func color(for health: SyncHealth) -> Color {
        switch health {
        case .synced:
            return AppTheme.accent
        case .syncing:
            return AppTheme.primary
        case .delayed:
            return .orange
        }
    }
}
