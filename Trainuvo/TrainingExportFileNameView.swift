import SwiftUI
import UIKit

struct TrainingExportFileNameView: View {
    let sourceURL: URL
    var onExportCompleted: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var fileName: String
    @State private var sharedFile: SharedFile?
    @State private var shareState = TrainingExportShareState()
    @State private var errorMessage: String?
    @FocusState private var nameFocused: Bool

    private struct SharedFile: Identifiable {
        let id = UUID()
        let url: URL
    }

    init(sourceURL: URL, onExportCompleted: @escaping () -> Void = {}) {
        self.sourceURL = sourceURL
        self.onExportCompleted = onExportCompleted
        _fileName = State(initialValue: sourceURL.deletingPathExtension().lastPathComponent)
    }

    private var exportName: String {
        TrainingExportFileName.baseName(fileName, extension: sourceURL.pathExtension) ?? ""
    }

    private var validName: Bool { !exportName.isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                Section("Dateiname") {
                    HStack(spacing: 0) {
                        TextField("Dateiname", text: $fileName)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .focused($nameFocused)
                            .submitLabel(.done)
                            .onSubmit { nameFocused = false }
                        Text("." + sourceURL.pathExtension)
                            .foregroundStyle(.secondary)
                            .fixedSize()
                    }
                }
                if !validName {
                    Text("Gib einen Dateinamen ohne Schrägstrich, Doppelpunkt oder Steuerzeichen ein.")
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("Datei exportieren")
            .navigationBarTitleDisplayMode(.inline)
            .safeAreaInset(edge: .bottom) {
                Button(action: shareFile) {
                    Text("Sichern/Exportieren")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(!validName)
                .padding()
                .background(.bar)
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen", role: .cancel) { dismiss() }
                }
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Fertig") { nameFocused = false }
                }
            }
            .sheet(item: $sharedFile, onDismiss: {
                shareState.sheetDidDismiss()
                finishSharingIfReady()
            }) { file in
                TrainingActivityShareView(items: [file.url]) { completed, error in
                    guard shareState.complete(id: file.id, completed: completed,
                                              errorMessage: error?.localizedDescription) else { return }
                    sharedFile = nil
                    finishSharingIfReady()
                }
            }
            .alert("Export fehlgeschlagen", isPresented: Binding(
                get: { errorMessage != nil },
                set: { if !$0 { errorMessage = nil } }
            )) {
                Button("OK", role: .cancel) { errorMessage = nil }
            } message: {
                Text(errorMessage ?? "")
            }
        }
    }

    private func finishSharingIfReady() {
        guard let result = shareState.takeResultAfterDismissal() else { return }
        switch result {
        case .success:
            onExportCompleted()
            dismiss()
        case .cancelled:
            break
        case .failure(let message):
            errorMessage = message
        }
    }

    private func shareFile() {
        nameFocused = false
        let suffix = "." + sourceURL.pathExtension
        guard validName else { return }

        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        do {
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            let destination = directory.appendingPathComponent(exportName + suffix)
            try FileManager.default.copyItem(at: sourceURL, to: destination)
            let file = SharedFile(url: destination)
            shareState.begin(id: file.id)
            sharedFile = file
        } catch {
            try? FileManager.default.removeItem(at: directory)
            errorMessage = error.localizedDescription
        }
    }
}

// MARK: - iOS-Teilen-Menü

private struct TrainingActivityShareView: UIViewControllerRepresentable {
    let items: [Any]
    let onCompletion: @MainActor @Sendable (Bool, Error?) -> Void

    func makeUIViewController(
        context: Context
    ) -> UIActivityViewController {
        let controller = UIActivityViewController(
            activityItems: items,
            applicationActivities: nil
        )
        let completion = onCompletion
        controller.completionWithItemsHandler = { _, completed, _, error in
            Task { @MainActor in completion(completed, error) }
        }
        return controller
    }

    func updateUIViewController(
        _ uiViewController: UIActivityViewController,
        context: Context
    ) {}
}

