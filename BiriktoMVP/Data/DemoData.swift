import Foundation

enum DemoData {
    static let mainGoalID = UUID()

    static let goals: [Goal] = [
        Goal(
            id: mainGoalID,
            title: "İlk Evim",
            type: .house,
            targetAmount: 2_000_000,
            currentAmount: 640_000,
            targetDate: Calendar.current.date(byAdding: .year, value: 2, to: Date()) ?? Date()
        )
    ]

    static let transactions: [Transaction] = [
        Transaction(id: UUID(), goalID: mainGoalID, amount: 5_000, source: "Maaş", note: "Aylık birikim", createdAt: Date()),
        Transaction(id: UUID(), goalID: mainGoalID, amount: 2_500, source: "Ek gelir", note: "Freelance", createdAt: Date().addingTimeInterval(-86_400))
    ]

    static let challenges: [Challenge] = [
        Challenge(
            id: UUID(),
            title: "Haftalık İvme",
            description: "Bu hafta 10.000 TL biriktir",
            targetAmount: 10_000,
            progress: 7_500,
            rewardXP: 250
        ),
        Challenge(
            id: UUID(),
            title: "Günlük Adım",
            description: "Bugün en az 500 TL ekle",
            targetAmount: 500,
            progress: 0,
            rewardXP: 50
        )
    ]

    static let gamification = GamificationProfile(
        xp: 820,
        level: 4,
        streakDays: 6,
        badges: ["İlk Adım", "Disiplinli"]
    )
}
