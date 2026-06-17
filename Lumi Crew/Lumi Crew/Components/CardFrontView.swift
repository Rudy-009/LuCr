import SwiftUI

struct CardFrontView: View {
    let card: BirthdayCard
    var size: (w: Double, h: Double) = LuCr.cardPreviewSize

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Profile image or placeholder
            Group {
                if let uiImage = UIImage(named: card.sender.profileImageName) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                } else {
                    Color.lucrDarkSurface
                        .overlay {
                            Image(systemName: "person.fill")
                                .font(.system(size: 60))
                                .foregroundStyle(Color.lucrGray)
                        }
                }
            }
            .frame(width: size.w, height: size.h)
            .clipped()

            // Bottom gradient overlay
            LinearGradient(
                colors: [.black.opacity(0.7), .clear],
                startPoint: .bottom,
                endPoint: .center
            )

            // Text content
            VStack(alignment: .leading, spacing: 10) {
                Text(card.sender.name)
                    .font(size.h > 460 ? .pretendardBold45 : .pretendardBold40)
                    .foregroundStyle(.white)
                Text(card.messagePreview)
                    .font(size.h > 460 ? .pretendardMedium24 : .pretendardMedium20)
                    .foregroundStyle(.white)
                    .lineLimit(2)
            }
            .padding(30)
        }
        .frame(width: size.w, height: size.h)
        .clipShape(RoundedRectangle(cornerRadius: LuCr.cardCornerRadius))
    }
}
