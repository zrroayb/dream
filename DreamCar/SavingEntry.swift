import Foundation
import SwiftData

@Model
final class SavingEntry {
    var id: UUID
    var amount: Double
    var date: Date
    var goal: CarGoal?

    init(id: UUID = UUID(), amount: Double, date: Date = .now, goal: CarGoal? = nil) {
        self.id = id
        self.amount = amount
        self.date = date
        self.goal = goal
    }
}
