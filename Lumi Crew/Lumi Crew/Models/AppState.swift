import Foundation
import Observation

@Observable
final class AppState {
    var cards: [BirthdayCard] = BirthdayCard.mockData
    var birthdayPersonName: String = "LUMI"
    var daysUntilBirthday: Int = 96
    var selectedTab: AppTab = .home
}
