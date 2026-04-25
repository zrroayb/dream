import SwiftData
import SwiftUI

struct GoalListView: View {
    @Query(sort: \CarGoal.createdAt, order: .reverse) private var goals: [CarGoal]
    @State private var showCreate = false

    var body: some View {
        Group {
            if goals.isEmpty {
                emptyState
            } else {
                List {
                    ForEach(goals, id: \.id) { goal in
                        NavigationLink {
                            GoalDetailView(goal: goal)
                        } label: {
                            GoalRowView(goal: goal)
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
        }
        .navigationTitle("DreamCar")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showCreate = true
                } label: {
                    Label("Yeni hedef", systemImage: "plus.circle.fill")
                }
            }
        }
        .sheet(isPresented: $showCreate) {
            NavigationStack {
                CreateGoalView()
            }
        }
    }

    private var emptyState: some View {
        ContentUnavailableView {
            Label("Henüz hedef yok", systemImage: "car.side")
        } description: {
            Text("İlk hayal arabanı ekle; yol ve 3B sahne burada canlanacak.")
        } actions: {
            Button("Hedef oluştur") {
                showCreate = true
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

private struct GoalRowView: View {
    let goal: CarGoal

    private var progress: Double {
        ProgressCalculator.progress(totalSavings: goal.totalSavedAmount, carPrice: goal.carPrice)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(goal.carName)
                .font(.headline)
            HStack {
                Text(goal.carPrice, format: .currency(code: goal.currencyCode))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(Int((progress * 100).rounded()))%")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color.accentColor)
            }
            ProgressView(value: progress)
                .tint(.blue)
        }
        .padding(.vertical, 4)
    }
}

#Preview("Liste") {
    NavigationStack {
        GoalListView()
    }
    .modelContainer(ModelContainer.preview)
}
