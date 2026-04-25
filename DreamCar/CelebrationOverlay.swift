import SwiftUI

struct CelebrationOverlay: View {
    var carName: String
    var onDismiss: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.45)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Image(systemName: "flag.checkered.2.crossed")
                    .font(.system(size: 56))
                    .foregroundStyle(.yellow, .orange)

                Text("Hedefe ulaştın!")
                    .font(.title.weight(.bold))
                    .foregroundStyle(.white)

                Text("\(carName) artık yolun sonunda.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white.opacity(0.9))
                    .padding(.horizontal)

                Button("Harika", action: onDismiss)
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                    .controlSize(.large)
            }
            .padding(28)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
            .padding(.horizontal, 32)
        }
    }
}

#Preview {
    CelebrationOverlay(carName: "Tesla Model 3", onDismiss: {})
}
