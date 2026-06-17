import SwiftUI

struct TabBarView: View {
    @Binding var selection: AppTab
    var isDark: Bool = true

    var body: some View {
        HStack(spacing: -8) {
            // BG pill
            ZStack {
                // Glass fill + shadow
                Capsule()
                    .fill(isDark ? Color.black.opacity(0.6) : Color.white.opacity(0.85))
                    .shadow(color: .black.opacity(0.25), radius: 10, y: 4)

                // Glass effect overlay
                Capsule()
                    .fill(isDark ? Color.black.opacity(0.2) : Color.black.opacity(0.004))

                HStack(spacing: 0) {
                    ForEach(AppTab.allCases, id: \.self) { tab in
                        tabButton(tab)
                    }
                }
                .padding(.horizontal, 2)
            }
            .frame(width: 208, height: 54)
        }
        .padding(.bottom, 25)
    }

    @ViewBuilder
    private func tabButton(_ tab: AppTab) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selection = tab
            }
        } label: {
            ZStack {
                // Selection pill
                if selection == tab {
                    RoundedRectangle(cornerRadius: 100)
                        .fill(isDark ? Color(red: 18/255, green: 18/255, blue: 18/255) : Color.lucrLightSurface)
                        .frame(width: 106, height: 54)
                }

                VStack(spacing: 1) {
                    Image(systemName: tab.iconName)
                        .font(.system(size: 18, weight: .semibold))

                    Text(tab.title)
                        .font(.system(size: 10, weight: .semibold))
                }
                .foregroundStyle(
                    selection == tab
                    ? Color.lucrPink
                    : (isDark ? Color.lucrLightGray : Color.lucrDarkText)
                )
            }
            .frame(width: 102, height: 54)
        }
    }


}

#Preview {
    VStack {
        Spacer()
        TabBarView(selection: .constant(.home), isDark: true)
        TabBarView(selection: .constant(.cards), isDark: false)
    }
    .frame(maxWidth: .infinity)
    .background(Color.lucrDarkBg)
}
