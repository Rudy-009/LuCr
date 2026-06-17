import SwiftUI

struct HomeView: View {
    @Environment(AppState.self) private var appState
    @State private var showOpen = false

    var body: some View {
        ZStack {
            Color.lucrDarkBg.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                // Greeting
                VStack(alignment: .leading, spacing: 8) {
                    Text("Hi")
                        .font(.robotoSemiBold40)
                        .foregroundStyle(Color.lucrGray)

                    Text("\(appState.birthdayPersonName),\nHappy birthday!")
                        .font(.robotoHero)
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, LuCr.horizontalPadding)
                .padding(.top, 25)

                // Tap to open
                Text("Tap to open")
                    .font(.robotoRegular20)
                    .foregroundStyle(.white)
                    .padding(.horizontal, LuCr.horizontalPadding)
                    .padding(.top, 25)

                Spacer()

                // Bottom buttons
                HStack(spacing: 8) {
                    HomeButton(variant: .days, daysCount: appState.daysUntilBirthday) {
                        withAnimation(.spring(duration: 0.4)) {
                            showOpen = true
                        }
                    }

                    HomeButton(variant: .card) {
                        appState.selectedTab = .cards
                    }
                }
                .padding(.horizontal, LuCr.horizontalPadding)
                .padding(.bottom, 95) // space for tab bar
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // HomeOpen overlay
            if showOpen {
                HomeOpenView(name: appState.birthdayPersonName) {
                    withAnimation(.spring(duration: 0.4)) {
                        showOpen = false
                    }
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .zIndex(1)
            }
        }
    }
}

#Preview {
    HomeView()
        .environment(AppState())
}
