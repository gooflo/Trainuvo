import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var activeAlert: SettingsAlert?
    @State private var importingTrainings = false
    @State private var exportingTrainings = false
    @State private var deletingTrainings = false
    @State private var pendingResult: String?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    NavigationLink {
                        BodyweightGoalCalculatorView()
                    } label: {
                        Label("Zielgewichte berechnen", systemImage: "calculator")
                    }
                } header: {
                    Color.clear
                        .frame(height: 16)
                        .accessibilityHidden(true)
                }
                Section {
                    Button("Krafttrainings exportieren (CSV)", systemImage: "square.and.arrow.up") { exportingTrainings = true }
                } header: {
                    Text("Import und Export")
                } footer: {
                    Text("Krafttrainings mit allen Satzgruppen als CSV exportieren. In der Exportansicht stehen außerdem Text, Excel und JSON zur Verfügung.")
                }
                Section {
                    Button {
                        importingTrainings = true
                    } label: {
                        Label {
                            Text("Krafttrainings importieren (CSV)")
                                .lineLimit(nil)
                                .fixedSize(horizontal: false, vertical: true)
                        } icon: {
                            Image(systemName: "square.and.arrow.down")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .accessibilityLabel("Krafttrainings importieren (CSV)")
                    .accessibilityIdentifier("trainingCSVImportEntry")
                } footer: {
                    Text("Krafttrainings aus einer CSV-Datei mit allen Satzgruppen importieren. Prüfe die Übungszuordnung und wähle neue Übungen in der Vorschau ausdrücklich aus.")
                }
                Section {
                    Button("Trainings nach Zeitraum löschen", systemImage: "calendar.badge.minus", role: .destructive) {
                        deletingTrainings = true
                    }
                } footer: {
                    Text("Trainings aller Übungen mit Von–Bis-Auswahl und Bestätigung löschen. Übungen, Ziele, Vorlagen und Tagesnotizen bleiben erhalten.")
                }
                Section {
                    Button("Beispieldaten anlegen", systemImage: "dumbbell") { createExamples() }
                } footer: {
                    Text("Vier Übungen mit Standardsätzen und Trainings vom 14. und 17.11.2026. Gleichnamige Übungen werden wiederverwendet, fehlende Beispieltrainings ergänzt.")
                }
                Section {
                    Button("Alles löschen", systemImage: "trash", role: .destructive) {
                        activeAlert = .confirmDelete
                    }
                } footer: {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Löscht alle Übungen, Trainings, Standardsätze und Tageskommentare auf diesem Gerät und nach iCloud-Abgleich auf deinen anderen Geräten nach Bestätigung.")
                        CloudSyncInfoView()
                    }
                }
            }
            .accessibilityIdentifier("settingsForm")
            .navigationTitle("Einstellungen")
            .sheet(isPresented: $importingTrainings, onDismiss: showPendingResult) {
                TrainingCSVImportView { pendingResult = $0 }
            }
            .sheet(isPresented: $deletingTrainings, onDismiss: showPendingResult) {
                TrainingRangeDeletionView { pendingResult = $0 }
            }
            .sheet(isPresented: $exportingTrainings) { TrainingExportView() }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fertig") { dismiss() }
                }
            }
            .alert(activeAlert?.title ?? "", isPresented: Binding(
                get: { activeAlert != nil },
                set: { if !$0 { activeAlert = nil } }
            ), presenting: activeAlert) { alert in
                switch alert {
                case .confirmDelete:
                    Button("Abbrechen", role: .cancel) {}
                    Button("Alles endgültig löschen", role: .destructive) { deleteAll() }
                case .result, .error:
                    Button("OK", role: .cancel) {}
                }
            } message: { alert in
                Text(alert.message)
            }
        }
    }

    private func showPendingResult() {
        guard let result = pendingResult else { return }
        pendingResult = nil
        activeAlert = .result(result)
    }

    private enum SettingsAlert {
        case confirmDelete
        case result(String)
        case error(String)

        var title: String {
            switch self {
            case .confirmDelete: "Alle Daten löschen?"
            case .result: "Fertig"
            case .error: "Aktion fehlgeschlagen"
            }
        }

        var message: String {
            switch self {
            case .confirmDelete: "Alle Übungen, Trainings, Standardsätze und Tageskommentare werden dauerhaft gelöscht, auch auf deinen anderen synchronisierten Geräten."
            case .result(let message), .error(let message): message
            }
        }
    }

    private func createExamples() {
        do {
            let result = try TrainingDataOperations.createExamples(in: modelContext)
            activeAlert = .result("\(result.exercisesCreated) Übungen und \(result.trainingsCreated) Beispieltrainings angelegt.")
        } catch {
            activeAlert = .error(error.localizedDescription)
        }
    }

    private func deleteAll() {
        do {
            try TrainingDataOperations.deleteAll(in: modelContext)
        } catch {
            activeAlert = .error(error.localizedDescription)
        }
    }
}
