import SwiftUI

struct ChallengeCardView: View {
    let challenge: Challenge

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(challenge.title)
                    .font(.headline)
                Spacer()
                Text("+\(challenge.rewardXP) XP")
                    .font(.caption)
                    .foregroundStyle(AppTheme.primary)
            }

            Text(challenge.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            ProgressView(value: min(challenge.progress / challenge.targetAmount, 1.0))
                .tint(challenge.isCompleted ? AppTheme.success : AppTheme.primary)

            Text(challenge.isCompleted ? "Tamamlandı 🎉" : "\(Int(challenge.progress)) / \(Int(challenge.targetAmount)) TL")
                .font(.caption)
                .foregroundStyle(challenge.isCompleted ? AppTheme.success : .secondary)
        }
        .padding(16)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}
