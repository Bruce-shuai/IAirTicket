import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            HomeDashboardView()
                .tabItem {
                    Label("首页", systemImage: "airplane")
                }

            SubscriptionListOnlyView()
                .tabItem {
                    Label("订阅", systemImage: "bell.badge")
                }

            PlaceholderProfileView()
                .tabItem {
                    Label("我的", systemImage: "person.crop.circle")
                }
        }
    }
}

private struct SubscriptionListOnlyView: View {
    var body: some View {
        NavigationStack {
            SubscriptionListView(
                subscriptions: PreviewFixtures.subscriptions,
                selectedID: PreviewFixtures.subscriptions.first?.id,
                onSelect: { _ in }
            )
            .padding(20)
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("我的订阅")
        }
    }
}

private struct PlaceholderProfileView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(AppTheme.primary)

                Text("MVP 阶段这里可承接登录态、设备绑定与通知授权状态。")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(AppTheme.textSecondary)
                    .padding(.horizontal, 28)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("我的")
        }
    }
}
