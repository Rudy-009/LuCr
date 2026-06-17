import Foundation

enum TimeSlot: String, CaseIterable, Identifiable {
    case am = "오전"
    case pm = "오후"

    var id: String { rawValue }
}

struct BirthdayCard: Identifiable, Hashable {
    let id: UUID
    let sender: Sender
    let messagePreview: String
    let fullMessage: String
    let sentAt: Date

    var timeSlot: TimeSlot {
        let hour = Calendar.current.component(.hour, from: sentAt)
        return hour < 12 ? .am : .pm
    }
}

extension BirthdayCard {
    static let mockData: [BirthdayCard] = {
        let cal = Calendar.current
        let today = Date()
        func date(hour: Int) -> Date {
            cal.date(bySettingHour: hour, minute: 0, second: 0, of: today) ?? today
        }

        return [
            BirthdayCard(
                id: UUID(), sender: Sender(id: UUID(), name: "Ddeochi", profileImageName: "profile_ddeochi"),
                messagePreview: "루미? 요즘 내가\n5층에서 미는 멘토임",
                fullMessage: "생일 진심으로 축하해요. 오늘 하루는 평소보다 더 많이 웃고, 맛있는 것도 먹고, 좋은 사람들한테 축하도 많이 받았으면 좋겠어요. 앞으로 하고 싶은 일들도 하나씩 잘 풀리고, 몸도 마음도 건강하게 행복한 날들이 많아지길 바랍니다. 오늘의 주인공답게 기분 좋은 하루 보내세요.",
                sentAt: date(hour: 9)
            ),
            BirthdayCard(
                id: UUID(), sender: Sender(id: UUID(), name: "Kyeozo", profileImageName: "profile_kyeozo"),
                messagePreview: "루미 생일 축하하고\n싶었는데...",
                fullMessage: "루미야 생일 진심으로 축하해. 항상 응원하고 있어. 올해도 건강하고 행복하길 바라!",
                sentAt: date(hour: 10)
            ),
            BirthdayCard(
                id: UUID(), sender: Sender(id: UUID(), name: "Jinsu", profileImageName: "profile_jinsu"),
                messagePreview: "야 루미 생일인 거\n알고 있었음",
                fullMessage: "루미야 사실 오늘이 생일인 거 진작부터 알고 있었어. 행복한 하루 보내!",
                sentAt: date(hour: 11)
            ),
            BirthdayCard(
                id: UUID(), sender: Sender(id: UUID(), name: "Sora", profileImageName: "profile_sora"),
                messagePreview: "오후에 케이크\n사줄게 기대해",
                fullMessage: "루미야 오후에 케이크 사줄 테니까 기대해! 생일 진짜 축하해 올해도 잘 부탁해.",
                sentAt: date(hour: 14)
            ),
            BirthdayCard(
                id: UUID(), sender: Sender(id: UUID(), name: "Minjae", profileImageName: "profile_minjae"),
                messagePreview: "늦었지만 생일\n축하해 루미야",
                fullMessage: "루미야 조금 늦었지만 진심으로 생일 축하해. 앞으로도 좋은 일만 가득하길!",
                sentAt: date(hour: 18)
            ),
        ]
    }()
}
