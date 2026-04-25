import SwiftData
import SwiftUI

struct GoalDetailView: View {
    @Bindable var goal: CarGoal
    @State private var showAddSavings = false
    @State private var showCelebration = false
    @State private var didShowCelebrationThisSession = false
    /// Şablon: sahneyi gerçek veriden bağımsız kaydırıp 3B hissini görmek için.
    @State private var useManualScenePreview = true
    @State private var manualSceneProgress: Double = 0.25

    private let sceneMaxMeters: Double = 100

    private var realProgress: Double {
        ProgressCalculator.progress(totalSavings: goal.totalSavedAmount, carPrice: goal.carPrice)
    }

    private var sceneProgress: Double {
        useManualScenePreview ? manualSceneProgress : realProgress
    }

    private var remaining: Double {
        ProgressCalculator.remaining(carPrice: goal.carPrice, totalSavings: goal.totalSavedAmount)
    }

    private var monthsLeft: Int? {
        ProgressCalculator.estimatedMonthsRemaining(
            remainingAmount: remaining,
            monthlySaving: goal.monthlySavingTarget
        )
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                RoadJourneySceneView(
                    progress: sceneProgress,
                    maxDistanceMeters: sceneMaxMeters,
                    carName: goal.carName
                )

                scenePreviewControls

                metricsGrid

                if realProgress >= 1 {
                    completionBanner
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(goal.carName)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showAddSavings = true
                } label: {
                    Label("Birikim", systemImage: "plus.circle.fill")
                }
            }
        }
        .sheet(isPresented: $showAddSavings) {
            AddSavingsView(goal: goal)
        }
        .onChange(of: realProgress) { _, new in
            guard new >= 1, !didShowCelebrationThisSession else { return }
            showCelebration = true
            didShowCelebrationThisSession = true
        }
        .onAppear {
            guard realProgress >= 1, !didShowCelebrationThisSession else { return }
            showCelebration = true
            didShowCelebrationThisSession = true
        }
        .fullScreenCover(isPresented: $showCelebration) {
            CelebrationOverlay(carName: goal.carName) {
                showCelebration = false
            }
        }
    }

    private var scenePreviewControls: some View {
        VStack(alignment: .leading, spacing: 10) {
            Toggle("Sahneyi elle kaydır (şablon)", isOn: $useManualScenePreview)
                .font(.subheadline.weight(.medium))

            if useManualScenePreview {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Gerçek ilerleme: \(percentString(realProgress))")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Slider(value: $manualSceneProgress, in: 0 ... 1)
                    Text("Önizleme: \(percentString(manualSceneProgress)) — arabayı yaklaştırıp uzaklaştır.")
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                }
            } else {
                Text("Sahne, kayıtlı birikimlere göre güncelleniyor.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text("İleride burada gerçek 3B model (USDZ / RealityKit) kullanılacak; yol ve mesafe mantığı aynı kalır.")
                .font(.caption2)
                .foregroundStyle(.tertiary)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var metricsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            metricTile(title: "Hedef", value: goal.carPrice.formatted(.currency(code: goal.currencyCode)))
            metricTile(title: "Birikim", value: goal.totalSavedAmount.formatted(.currency(code: goal.currencyCode)))
            metricTile(title: "Kalan", value: remaining.formatted(.currency(code: goal.currencyCode)))
            metricTile(title: "İlerleme", value: percentString(realProgress))
            if let monthsLeft {
                metricTile(title: "Tahmini süre", value: "~\(monthsLeft) ay")
            }
        }
    }

    private func metricTile(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.body.weight(.semibold))
                .minimumScaleFactor(0.8)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var completionBanner: some View {
        Label("Bu hedef tamamlandı.", systemImage: "checkmark.seal.fill")
            .font(.headline)
            .foregroundStyle(.green)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.green.opacity(0.12), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private func percentString(_ p: Double) -> String {
        let clamped = min(max(p, 0), 1)
        return "\(Int((clamped * 100).rounded()))%"
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: CarGoal.self, SavingEntry.self, configurations: config)
    let goal = CarGoal(carName: "Örnek Coupe", carPrice: 2_400_000, currencyCode: "TRY", monthlySavingTarget: 25_000, initialSavings: 420_000)
    return NavigationStack {
        GoalDetailView(goal: goal)
    }
    .modelContainer(container)
}
