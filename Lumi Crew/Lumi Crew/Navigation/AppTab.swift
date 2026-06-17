import Foundation

enum AppTab: String, CaseIterable {
    case home
    case cards

    var title: String {
        switch self {
        case .home:  return "홈"
        case .cards: return "Cards"
        }
    }

    var iconName: String {
        switch self {
        case .home:  return "house.fill"
        case .cards: return "rectangle.on.rectangle"
        }
    }
}
