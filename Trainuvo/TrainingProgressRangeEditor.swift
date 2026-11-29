import SwiftUI

struct TrainingProgressRangeEditor: View {
    let calendar: Calendar
    let onApply: (TrainingProgressWindow) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var from: Date
    @State private var through: Date

    init(window: TrainingProgressWindow, calendar: Calendar,
         onApply: @escaping (TrainingProgressWindow) -> Void) {
        self.calendar = calendar
        self.onApply = onApply
        let today = calendar.startOfDay(for: Date())
        _from = State(initialValue: min(calendar.startOfDay(for: window.start), today))
        _through = State(initialValue: min(calendar.startOfDay(for: window.end.addingTimeInterval(-1)), today))
    }

    private var selection: TrainingProgressWindow? {
        try? TrainingProgressWindow.custom(from: from, through: through, calendar: calendar)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    DatePicker("Von", selection: $from, in: ...Date(), displayedComponents: .date)
                    DatePicker("Bis", selection: $through, in: ...Date(), displayedComponents: .date)
                } footer: {
                    Text("Beide Kalendertage sind vollständig enthalten.")
                }
                if selection == nil {
                    Text("Von darf nicht nach Bis liegen. Bitte einen Zeitraum bis spätestens heute wählen.")
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("Eigener Zeitraum")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen", role: .cancel) { dismiss() }
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button {
                    guard let selection else { return }
                    onApply(selection)
                    dismiss()
                } label: {
                    Text("Übernehmen").frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(selection == nil)
                .padding()
                .background(.bar)
            }
        }
    }
}
