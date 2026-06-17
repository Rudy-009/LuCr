import SwiftUI

struct RootView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        @Bindable var appState = appState

        ZStack(alignment: .bottom) {
            Group {
                switch appState.selectedTab {
                case .home:
                    HomeView()
                case .cards:
                    CardListView()
                }
            }
            .animation(.easeInOut(duration: 0.2), value: appState.selectedTab)

            TabBarView(
                selection: $appState.selectedTab,
                isDark: appState.selectedTab == .home
            )
        }
    }
}

#Preview {
    RootView()
        .environment(AppState())
}
