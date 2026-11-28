import SwiftUI
import SwiftData

struct TrainingRangeDeletionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Environment(\.calendar) private var calendar
    var onDeleted: (String) -> Void = { _ in }
    @State private var from = Date()
    @State private var through = Date()
    @State private var preview: TrainingRangeDeletion.Preview?
    @State private var previewError: String?
    @State private var confirmation: TrainingRangeDeletion.Preview?
    @State private var operationError: String?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    DatePicker("Von", selection: $from, displayedComponents: .date)
                    DatePicker("Bis", selection: $through, displayedComponents: .date)
                } header: {
                    Text("Zeitraum einschließlich beider Tage")
                } footer: {
                    Text("Gilt für alle Übungen und Übungstypen. Nur Trainings und ihre Satzgruppen werden gelöscht. Übungen, Ziele, Vorlagen und Tagesnotizen bleiben erhalten. Die Löschung wird über iCloud auf deine anderen Geräte übertragen.")
                }
                Section("Vorschau") {
                    if let preview {
                        LabeledContent("Betroffene Trainings", value: "\(preview.count)")
                        if preview.count == 0 {
                            Text("Keine Trainings in diesem Zeitraum.").foregroundStyle(.secondary)
                        }
                    }
                    if let previewError {
                        Text(previewError).foregroundStyle(.red)
                    }
                    if let operationError {
                        Text(operationError).foregroundStyle(.red)
                    }
                    Button("Vorschau aktualisieren", systemImage: "arrow.clockwise") { refresh() }
                }
            }
            .navigationTitle("Trainings löschen")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") { dismiss() }
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button(role: .destructive) {
                    if let preview, preview.count > 0 { confirmation = preview }
                } label: {
                    Text("Trainings löschen").frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                .controlSize(.large)
                .disabled((preview?.count ?? 0) == 0)
                .padding()
                .background(.bar)
            }
            .onAppear { refresh() }
            .onChange(of: from) { _, _ in refresh() }
            .onChange(of: through) { _, _ in refresh() }
            .alert("Trainings endgültig löschen?", isPresented: Binding(
                get: { confirmation != nil },
                set: { if !$0 { confirmation = nil } }
            ), presenting: confirmation) { selection in
                Button("Abbrechen", role: .cancel) {}
                Button("Endgültig löschen", role: .destructive) { delete(selection) }
            } message: { selection in
                Text("\(selection.count) Trainings vom \(selection.range.from.formatted(date: .numeric, time: .omitted)) bis einschließlich \(selection.range.through.formatted(date: .numeric, time: .omitted)) dauerhaft löschen? Übungen, Ziele, Vorlagen und Tagesnotizen bleiben erhalten.")
            }
        }
    }

    private func refresh() {
        preview = nil
        previewError = nil
        operationError = nil
        do {
            preview = try TrainingRangeDeletion.preview(from: from, through: through,
                                                       container: modelContext.container, calendar: calendar)
        } catch { previewError = error.localizedDescription }
    }

    private func delete(_ selection: TrainingRangeDeletion.Preview) {
        do {
            let count = try TrainingRangeDeletion.delete(selection, container: modelContext.container)
            onDeleted("\(count) Trainings gelöscht. Übungen, Ziele, Vorlagen und Tagesnotizen wurden erhalten.")
            dismiss()
        } catch {
            refresh()
            operationError = error.localizedDescription
        }
    }
}
