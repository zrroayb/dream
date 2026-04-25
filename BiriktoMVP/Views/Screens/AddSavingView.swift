import SwiftUI

struct AddSavingView: View {
    @ObservedObject var viewModel: HomeViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var amountText = ""
    @State private var source = "Maaş"
    @State private var note = ""

    private let quickAmounts: [Double] = [100, 250, 500, 1000]

    var body: some View {
        NavigationStack {
            Form {
                Section("Tutar") {
                    TextField("Örn: 500", text: $amountText)
                        .keyboardType(.decimalPad)

                    HStack {
                        ForEach(quickAmounts, id: \.self) { amount in
                            Button("\(Int(amount))") {
                                amountText = String(Int(amount))
                            }
                            .buttonStyle(.bordered)
                        }
                    }
                }

                Section("Detay") {
                    TextField("Kaynak", text: $source)
                    TextField("Not", text: $note)
                }
            }
            .navigationTitle("Para Ekle")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Vazgeç") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Kaydet") {
                        guard let amount = Double(amountText.replacingOccurrences(of: ",", with: ".")) else { return }
                        viewModel.addSaving(amount: amount, source: source, note: note)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}
