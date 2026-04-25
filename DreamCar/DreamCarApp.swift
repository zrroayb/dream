import SwiftData
import SwiftUI

@main
struct DreamCarApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([CarGoal.self, SavingEntry.self])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
