import SwiftData

extension ModelContainer {
    static let preview: ModelContainer = {
        let schema = Schema([CarGoal.self, SavingEntry.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        return try! ModelContainer(for: schema, configurations: [config])
    }()
}
