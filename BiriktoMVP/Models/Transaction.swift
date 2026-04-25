import Foundation

struct Transaction: Identifiable {
    let id: UUID
    let goalID: UUID
    let amount: Double
    let source: String
    let note: String
    let createdAt: Date
}
