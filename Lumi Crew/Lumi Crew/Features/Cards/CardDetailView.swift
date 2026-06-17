import SwiftUI

struct CardDetailView: View {
    let card: BirthdayCard
    @Environment(\.dismiss) private var dismiss
    @State private var isFlipped = false

    var body: some View {
        ZStack {
            // Background changes based on flip state
            (isFlipped ? Color.lucrDarkBg : Color.lucrLightBg)
                .ignoresSafeArea()
                .animation(.easeInOut(duration: LuCr.flipDuration), value: isFlipped)

            VStack(spacing: 0) {
                // Back button (Liquid Glass style)
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        ZStack {
                            Circle()
                                .fill(
                                    isFlipped
                                    ? Color.white.opacity(0.15)
                                    : Color.black.opacity(0.06)
                                )
                                .frame(width: 48, height: 48)
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(isFlipped ? .white : .lucrDarkText)
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal, LuCr.horizontalPadding)
                .padding(.top, 8)

                Spacer()

                // Card
                CardFlipView(card: card, isFlipped: $isFlipped)

                // Swipe hint
                Text("Swipe to 뒤집기")
                    .font(.robotoMedium20)
                    .foregroundStyle(isFlipped ? .white : .lucrDarkText)
                    .padding(.top, 24)

                Spacer()
            }
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    CardDetailView(card: BirthdayCard.mockData[0])
}
