import SwiftUI

enum HomeButtonVariant {
    case days
    case card
    case lightDays
    case lightCard
}

struct HomeButton: View {
    let variant: HomeButtonVariant
    var daysCount: Int = 96
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                RoundedRectangle(cornerRadius: LuCr.buttonCornerRadius)
                    .fill(backgroundColor)

                switch variant {
                case .days:
                    daysContent(textColor: .white, subColor: .white)
                case .card:
                    cardContent(textColor: .lucrDarkText, iconBgColor: .lucrDarkText, iconColor: .white)
                case .lightDays:
                    daysContent(textColor: .lucrDarkText, subColor: .lucrGray)
                case .lightCard:
                    cardContent(textColor: .white, iconBgColor: .white, iconColor: .lucrDarkText)
                }
            }
            .frame(width: LuCr.buttonSize.w, height: LuCr.buttonSize.h)
        }
    }

    private var backgroundColor: Color {
        switch variant {
        case .days:      return .lucrDarkSurface
        case .card:      return .white
        case .lightDays: return Color(red: 238/255, green: 238/255, blue: 238/255)
        case .lightCard: return .lucrDarkText
        }
    }

    @ViewBuilder
    private func daysContent(textColor: Color, subColor: Color) -> some View {
        VStack(spacing: 2) {
            Text("\(daysCount)")
                .font(.pretendardBold80)
                .foregroundStyle(textColor)
            Text("days")
                .font(.pretendardRegular26)
                .foregroundStyle(subColor)
        }
    }

    @ViewBuilder
    private func cardContent(textColor: Color, iconBgColor: Color, iconColor: Color) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Spacer()
                // Arrow icon circle
                ZStack {
                    Circle()
                        .fill(iconBgColor)
                        .frame(width: 40, height: 40)
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(iconColor)
                }
            }

            Spacer()

            Text("Card")
                .font(.pretendardSemiBold30)
                .foregroundStyle(textColor)
        }
        .padding(.top, 14)
        .padding(.bottom, 20)
        .padding(.leading, 24)
        .padding(.trailing, 14)
    }
}

#Preview {
    HStack(spacing: 8) {
        HomeButton(variant: .days, action: {})
        HomeButton(variant: .card, action: {})
    }
    .padding()
    .background(Color.lucrDarkBg)
}
