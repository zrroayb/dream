import Foundation

enum GoalType: String, CaseIterable, Identifiable {
    case house = "Ev"
    case car = "Araba"
    case custom = "Özel"

    var id: String { rawValue }
}

struct Goal: Identifiable {
    let id: UUID
    var title: String
    var type: GoalType
    var targetAmount: Double
    var currentAmount: Double
    var targetDate: Date

    var progress: Double {
        guard targetAmount > 0 else { return 0 }
        return min(currentAmount / targetAmount, 1)
    }

    var remainingAmount: Double {
        max(targetAmount - currentAmount, 0)
    }
}
