import Foundation

struct Challenge: Identifiable {
    let id: UUID
    var title: String
    var description: String
    var targetAmount: Double
    var progress: Double
    var rewardXP: Int

    var isCompleted: Bool {
        progress >= targetAmount
    }
}
