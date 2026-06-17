import SwiftUI

struct HomeOpenView: View {
    let name: String
    let onDismiss: () -> Void

    private let message = "The most hansome\nfunny great\ngorgeous\nawsome\ngod damn jesus\nsexy adorable"

    var body: some View {
        ZStack {
            Color.lucrDarkBg.ignoresSafeArea()
                .onTapGesture { onDismiss() }

            VStack(alignment: .leading, spacing: 16) {
                Text("Hi")
                    .font(.robotoSemiBold40)
                    .foregroundStyle(Color.lucrGray)

                // Gradient text message
                Text(message)
                    .font(.roboto("SemiBold", size: 42))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.lucrPink, .orange, .pink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Text("\(name),\nHappy birthday!")
                    .font(.robotoHero)
                    .foregroundStyle(.white)

                Text("From. 1st Lumi Crew")
                    .font(.robotoMedium20)
                    .foregroundStyle(.white)
                    .padding(.top, 6)

                Spacer()
            }
            .padding(.horizontal, LuCr.horizontalPadding)
            .padding(.top, 25)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    HomeOpenView(name: "LUMI", onDismiss: {})
}
