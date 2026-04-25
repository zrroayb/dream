import Foundation
import SwiftData

@Model
final class CarGoal {
    var id: UUID
    var carName: String
    var carPrice: Double
    var currencyCode: String
    var monthlySavingTarget: Double?
    /// Amount the user already had when creating this goal; total saved = this + sum of `savingEntries`.
    var initialSavings: Double
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \SavingEntry.goal)
    var savingEntries: [SavingEntry] = []

    init(
        id: UUID = UUID(),
        carName: String,
        carPrice: Double,
        currencyCode: String,
        monthlySavingTarget: Double? = nil,
        initialSavings: Double = 0,
        createdAt: Date = .now
    ) {
        self.id = id
        self.carName = carName
        self.carPrice = carPrice
        self.currencyCode = currencyCode
        self.monthlySavingTarget = monthlySavingTarget
        self.initialSavings = initialSavings
        self.createdAt = createdAt
    }

    var totalSavedAmount: Double {
        initialSavings + savingEntries.reduce(0) { $0 + $1.amount }
    }
}
