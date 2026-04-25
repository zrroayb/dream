import SwiftData
import SwiftUI

struct AddSavingsView: View {
    @Bindable var goal: CarGoal
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var amount = ""

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Tutar", text: $amount)
                        .keyboardType(.decimalPad)
                } footer: {
                    Text("Bu tutar sadece \(goal.carName) hedefine eklenir.")
                }
                Section {
                    Button("Ekle") {
                        add()
                    }
                    .disabled(parsedAmount == nil || parsedAmount! <= 0)
                }
            }
            .navigationTitle("Birikim ekle")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("İptal") { dismiss() }
                }
            }
        }
    }

    private var parsedAmount: Double? {
        let raw = amount.replacingOccurrences(of: ",", with: ".")
        guard !raw.isEmpty else { return nil }
        return Double(raw)
    }

    private func add() {
        guard let v = parsedAmount, v > 0 else { return }
        let entry = SavingEntry(amount: v, goal: goal)
        modelContext.insert(entry)
        dismiss()
    }
}

#Preview {
    AddSavingsView(goal: CarGoal(carName: "Örnek", carPrice: 1_000_000, currencyCode: "TRY", initialSavings: 100_000))
        .modelContainer(ModelContainer.preview)
}
