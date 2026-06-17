import SwiftUI

struct CardBackView: View {
    let card: BirthdayCard
    var size: (w: Double, h: Double) = LuCr.cardFullSize

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: LuCr.cardCornerRadius)
                .fill(Color.white)

            VStack(alignment: .leading, spacing: 0) {
                // Sender name at top
                Text(card.sender.name)
                    .font(.pretendardSemiBold20)
                    .foregroundStyle(Color.lucrDarkText)

                Spacer()

                // Message title
                Text(card.messagePreview)
                    .font(.pretendardBold28)
                    .foregroundStyle(Color.lucrDarkText)
                    .padding(.bottom, 20)

                // Full message body
                Text(card.fullMessage)
                    .font(.pretendardMedium18)
                    .foregroundStyle(Color.lucrDarkText)
                    .lineSpacing(4)
            }
            .padding(32)
        }
        .frame(width: size.w, height: size.h)
        .clipShape(RoundedRectangle(cornerRadius: LuCr.cardCornerRadius))
        // Pre-rotate so text reads correctly when card is flipped
        .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
    }
}
