import SwiftUI

struct CardFlipView: View {
    let card: BirthdayCard
    @Binding var isFlipped: Bool
    @State private var degrees: Double = 0

    var body: some View {
        ZStack {
            CardFrontView(card: card, size: LuCr.cardFullSize)
                .opacity(degrees < 90 ? 1 : 0)
                .rotation3DEffect(.degrees(degrees), axis: (x: 0, y: 1, z: 0))

            CardBackView(card: card, size: LuCr.cardFullSize)
                .opacity(degrees >= 90 ? 1 : 0)
                .rotation3DEffect(.degrees(degrees - 180), axis: (x: 0, y: 1, z: 0))
        }
        .onTapGesture { flip() }
        .gesture(
            DragGesture(minimumDistance: 50)
                .onEnded { _ in flip() }
        )
    }

    private func flip() {
        withAnimation(.spring(duration: LuCr.flipDuration)) {
            let newFlipped = degrees < 90
            degrees = newFlipped ? 180 : 0
            isFlipped = newFlipped
        }
    }
}
