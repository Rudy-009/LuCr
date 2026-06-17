import SwiftUI

struct CardListView: View {
    @Environment(AppState.self) private var appState
    @State private var selectedSlot: TimeSlot = .am
    @State private var selectedCard: BirthdayCard?

    private var filteredCards: [BirthdayCard] {
        appState.cards.filter { $0.timeSlot == selectedSlot }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.lucrLightBg.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 0) {
                    // Header
                    Text("HBD \(appState.birthdayPersonName)")
                        .font(.robotoHeading)
                        .foregroundStyle(Color.lucrDarkText)
                        .padding(.horizontal, LuCr.horizontalPadding)
                        .padding(.top, 25)

                    // Segmented control (centered)
                    HStack {
                        Spacer()
                        SegmentedControl(selection: $selectedSlot, isDark: false)
                        Spacer()
                    }
                    .padding(.top, 24)

                    Spacer()

                    // Horizontal card carousel
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(filteredCards) { card in
                                CardFrontView(card: card)
                                    .onTapGesture {
                                        selectedCard = card
                                    }
                                    .shadow(color: .black.opacity(0.1), radius: 12, y: 4)
                            }
                        }
                        .padding(.horizontal, (UIScreen.main.bounds.width - LuCr.cardPreviewSize.w) / 2)
                    }
                    .scrollTargetBehavior(.viewAligned)

                    // Tap to open
                    Text("Tap to open")
                        .font(.robotoMedium20)
                        .foregroundStyle(Color.lucrDarkText)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 16)

                    Spacer()
                        .frame(height: 95) // tab bar space
                }
            }
            .navigationDestination(item: $selectedCard) { card in
                CardDetailView(card: card)
            }
        }
    }
}

#Preview {
    CardListView()
        .environment(AppState())
}
