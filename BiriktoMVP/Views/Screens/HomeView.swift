import SwiftUI

struct HomeView: View {
    @StateObject var viewModel = HomeViewModel()
    @State private var showAddSheet = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Günaydın 👋")
                        .font(.system(size: 34, weight: .bold))

                    if let goal = viewModel.activeGoal {
                        GoalCardView(goal: goal)
                    }

                    HStack(spacing: 14) {
                        StatPill(title: "Level", value: "\(viewModel.gamification.level)")
                        StatPill(title: "XP", value: "\(viewModel.gamification.xp)")
                        StatPill(title: "Streak", value: "\(viewModel.gamification.streakDays) gün")
                    }

                    Text("Görevler")
                        .font(.title2.bold())

                    ForEach(viewModel.challenges) { challenge in
                        ChallengeCardView(challenge: challenge)
                    }
                }
                .padding(20)
            }
            .background(AppTheme.lightBackground.ignoresSafeArea())
            .navigationTitle("Birikto")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 22))
                            .foregroundStyle(AppTheme.primary)
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddSavingView(viewModel: viewModel)
            }
        }
    }
}

private struct StatPill: View {
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity)
        .padding(12)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
