import SwiftUI

struct SegmentedControl: View {
    @Binding var selection: TimeSlot
    var isDark: Bool = false

    var body: some View {
        HStack(spacing: 4) {
            ForEach(TimeSlot.allCases) { slot in
                Button {
                    withAnimation(.spring(duration: 0.3)) {
                        selection = slot
                    }
                } label: {
                    Text(slot.rawValue)
                        .font(selection == slot ? .pretendardSemiBold22 : .pretendardRegular22)
                        .foregroundStyle(
                            selection == slot
                            ? selectedTextColor
                            : Color.lucrGray
                        )
                        .frame(width: 75, height: 38)
                        .background {
                            if selection == slot {
                                Capsule()
                                    .fill(selectedBgColor)
                            }
                        }
                }
            }
        }
    }

    private var selectedBgColor: Color {
        isDark ? .white : .lucrDarkText
    }

    private var selectedTextColor: Color {
        isDark ? .lucrDarkText : .white
    }
}

#Preview {
    VStack(spacing: 20) {
        SegmentedControl(selection: .constant(.am), isDark: false)
        SegmentedControl(selection: .constant(.pm), isDark: true)
    }
    .padding()
}
