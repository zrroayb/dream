import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var goals: [Goal]
    @Published var transactions: [Transaction]
    @Published var challenges: [Challenge]
    @Published var gamification: GamificationProfile

    init(
        goals: [Goal] = DemoData.goals,
        transactions: [Transaction] = DemoData.transactions,
        challenges: [Challenge] = DemoData.challenges,
        gamification: GamificationProfile = DemoData.gamification
    ) {
        self.goals = goals
        self.transactions = transactions
        self.challenges = challenges
        self.gamification = gamification
    }

    var activeGoal: Goal? {
        goals.first
    }

    func addSaving(amount: Double, source: String, note: String) {
        guard amount > 0, var goal = activeGoal else { return }

        goal.currentAmount += amount
        if let index = goals.firstIndex(where: { $0.id == goal.id }) {
            goals[index] = goal
        }

        let transaction = Transaction(
            id: UUID(),
            goalID: goal.id,
            amount: amount,
            source: source,
            note: note,
            createdAt: Date()
        )
        transactions.insert(transaction, at: 0)

        let gainedXP = Int(amount * 0.1) + 20
        gamification.addXP(gainedXP)
        updateChallenges(by: amount)
    }

    private func updateChallenges(by amount: Double) {
        for index in challenges.indices {
            if !challenges[index].isCompleted {
                challenges[index].progress += amount
            }
        }
    }
}
