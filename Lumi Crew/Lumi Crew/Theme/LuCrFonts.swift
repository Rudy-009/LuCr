import SwiftUI

extension Font {
    // Roboto — headings & body text
    static func roboto(_ style: String, size: CGFloat) -> Font {
        .custom("Roboto-\(style)", size: size)
    }

    static let robotoHero       = roboto("Bold", size: 40)
    static let robotoHeading    = roboto("Bold", size: 42)
    static let robotoSemiBold40 = roboto("SemiBold", size: 40)
    static let robotoMedium20   = roboto("Medium", size: 20)
    static let robotoRegular20  = roboto("Regular", size: 20)

    // Pretendard — components & buttons
    static func pretendard(_ style: String, size: CGFloat) -> Font {
        .custom("Pretendard-\(style)", size: size)
    }

    static let pretendardBold80    = pretendard("Bold", size: 80)
    static let pretendardBold45    = pretendard("Bold", size: 45)
    static let pretendardBold40    = pretendard("Bold", size: 40)
    static let pretendardBold28    = pretendard("Bold", size: 28)
    static let pretendardSemiBold30 = pretendard("SemiBold", size: 30)
    static let pretendardSemiBold22 = pretendard("SemiBold", size: 22)
    static let pretendardSemiBold20 = pretendard("SemiBold", size: 20)
    static let pretendardMedium24  = pretendard("Medium", size: 24)
    static let pretendardMedium20  = pretendard("Medium", size: 20)
    static let pretendardMedium18  = pretendard("Medium", size: 18)
    static let pretendardRegular26 = pretendard("Regular", size: 26)
    static let pretendardRegular22 = pretendard("Regular", size: 22)
}
