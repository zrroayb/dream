import SwiftUI

struct GoalCardView: View {
    let goal: Goal

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text(goal.title)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(.white)
                Spacer()
                Text(goal.type.rawValue)
                    .font(.caption)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(.white.opacity(0.2))
                    .clipShape(Capsule())
                    .foregroundStyle(.white)
            }

            ProgressView(value: goal.progress)
                .tint(.white)

            Text("\(Int(goal.currentAmount)) TL / \(Int(goal.targetAmount)) TL")
                .font(.headline)
                .foregroundStyle(.white)

            Text("Kalan: \(Int(goal.remainingAmount)) TL")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.95))
        }
        .padding(20)
        .background(AppTheme.heroGradient)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .shadow(color: .black.opacity(0.15), radius: 16, y: 8)
    }
}
