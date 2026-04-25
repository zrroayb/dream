import SwiftData
import SwiftUI

struct CreateGoalView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var carName = ""
    @State private var carPrice = ""
    @State private var initialSavings = ""
    @State private var currencyCode = "TRY"
    @State private var monthlySaving = ""

    var body: some View {
        Form {
            Section("Araba") {
                TextField("Örn. BMW 320i", text: $carName)
                TextField("Hedef fiyat", text: $carPrice)
                    .keyboardType(.decimalPad)
                TextField("Para birimi (TRY, EUR…)", text: $currencyCode)
                    .textInputAutocapitalization(.characters)
            }
            Section("Birikim") {
                TextField("Şu an ne kadar biriktirdin?", text: $initialSavings)
                    .keyboardType(.decimalPad)
                TextField("Aylık hedef (isteğe bağlı)", text: $monthlySaving)
                    .keyboardType(.decimalPad)
            }
            Section {
                Button("Kaydet") {
                    save()
                }
                .disabled(!canSave)
            }
        }
        .navigationTitle("Yeni hedef")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Kapat") { dismiss() }
            }
        }
    }

    private var canSave: Bool {
        !carName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && Double(carPrice.replacingOccurrences(of: ",", with: ".")) ?? 0 > 0
    }

    private func save() {
        let price = Double(carPrice.replacingOccurrences(of: ",", with: ".")) ?? 0
        let initial = Double(initialSavings.replacingOccurrences(of: ",", with: ".")) ?? 0
        let monthly: Double? = {
            let raw = monthlySaving.replacingOccurrences(of: ",", with: ".")
            guard !raw.isEmpty, let v = Double(raw), v > 0 else { return nil }
            return v
        }()

        let code = currencyCode.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        let name = carName.trimmingCharacters(in: .whitespacesAndNewlines)

        let goal = CarGoal(
            carName: name,
            carPrice: price,
            currencyCode: code.isEmpty ? "TRY" : code,
            monthlySavingTarget: monthly,
            initialSavings: max(0, initial)
        )
        modelContext.insert(goal)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        CreateGoalView()
    }
    .modelContainer(ModelContainer.preview)
}
