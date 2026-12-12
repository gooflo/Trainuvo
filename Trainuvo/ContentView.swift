import SwiftUI
import SwiftData
import UIKit

struct ContentView: View {
    @Query(sort: [SortDescriptor(\Exercise.sortOrder), SortDescriptor(\Exercise.name)]) private var exercises: [Exercise]
    @Query(sort: \TrainingEntry.date, order: .reverse) private var entries: [TrainingEntry]
    @Query(TrainingDayDisplay.groupFetch) private var setGroups: [SetGroup]
    @Query private var dayNotes: [TrainingDayNote]
    @State private var noteDay: NoteDay?
    @State private var addingDayNote = false
    private struct NoteDay: Identifiable { let date: Date; var id: Date { date } }
    @State private var showingExercise = false
    @State private var showingHiddenExercises = false
    @State private var showingHelp = false
    @State private var showingExerciseOrder = false
    @State private var showingSettings = false
    @State private var editingTraining: TrainingEntry?
    @State private var quickTrainingExercise: Exercise?

    private static let trainingDayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "de_DE")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.timeZone = .autoupdatingCurrent
        formatter.dateFormat = "EEEE, dd.MM.yyyy"
        return formatter
    }()

    private var displayedExercises: [Exercise] {
        exercises.filter { showingHiddenExercises || !$0.isHiddenFromHome }
    }

    var body: some View {
        let days = TrainingDayDisplay.grouped(entries, notes: dayNotes, fetchedGroups: setGroups)
        let trainingDayCount = days.count { !$0.rows.isEmpty }
        let latestTrainings = TrainingDayDisplay.latestRowsByExercise(in: days)
        let latestStrengthTrainings = TrainingDayDisplay.latestRowsByExercise(in: days, activityType: .strength)

        return NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Trainuvo")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityAddTraits(.isHeader)
                    if exercises.isEmpty {
                        ContentUnavailableView {
                            Label("Dein Training beginnt hier", systemImage: "dumbbell")
                        } description: {
                            Text("Lege deine erste Übung an und wähle den passenden Übungstyp.")
                        } actions: {
                            Button("Übung anlegen") { showingExercise = true }
                                .buttonStyle(.borderedProminent)
                        }
                    } else {
                        HStack(alignment: .firstTextBaseline) {
                            Text("Übungen").font(.title2.bold())
                                .accessibilityAddTraits(.isHeader)
                            Spacer()
                            Menu {
                                Button("Übung anlegen", systemImage: "plus") {
                                    showingExercise = true
                                }
                                Button("Übungen sortieren", systemImage: "arrow.up.arrow.down") {
                                    showingExerciseOrder = true
                                }
                                .disabled(exercises.count < 2)
                                Toggle("Ausgeblendete Übungen anzeigen", isOn: $showingHiddenExercises)
                            } label: {
                                Label("Übungen verwalten", systemImage: "pencil")
                                    .labelStyle(.iconOnly)
                                    .frame(width: 44, height: 44)
                            }
                        }
                        if displayedExercises.isEmpty {
                            Text("Alle Übungen sind ausgeblendet. Über den Stift kannst du ausgeblendete Übungen anzeigen.")
                                .foregroundStyle(.secondary)
                        }
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 280), spacing: 12)], spacing: 12) {
                            ForEach(displayedExercises, id: \.id) { exercise in
                                ZStack(alignment: .topTrailing) {
                                    NavigationLink {
                                        ExerciseDetailView(exercise: exercise)
                                    } label: {
                                        GoalCard(
                                            exercise: exercise,
                                            latestTraining: latestTrainings[exercise.persistentModelID],
                                            latestStrengthTraining: latestStrengthTrainings[exercise.persistentModelID]
                                        )
                                    }
                                    .buttonStyle(.plain)
                                    Button {
                                        quickTrainingExercise = exercise
                                    } label: {
                                        Image(systemName: "plus.circle.fill")
                                            .font(.title2)
                                            .frame(width: 44, height: 44)
                                    }
                                    .buttonStyle(.borderless)
                                    .padding(4)
                                    .accessibilityLabel("Training für \(exercise.name) erfassen")
                                }
                            }
                        }
                    }
                    // The entry point is also visible before the first training or note.
                    VStack(alignment: .leading, spacing: 16) {
                        VStack(alignment: .leading, spacing: 8) {
                            Rectangle()
                                .fill(Color.secondary.opacity(0.6))
                                .frame(height: 3)
                                .accessibilityHidden(true)
                            HStack {
                                Text("Trainings")
                                    .font(.title2.bold())
                                    .accessibilityAddTraits(.isHeader)
                                Spacer(minLength: 8)
                                NavigationLink {
                                    ExerciseTrainingDaysView(days: days)
                                } label: {
                                    HStack(spacing: 4) {
                                        Text(trainingDayCount == 1 ? "1 Trainingstag" : "\(trainingDayCount) Trainingstage")
                                            .multilineTextAlignment(.trailing)
                                        Image(systemName: "chevron.right")
                                            .font(.caption2.weight(.semibold))
                                            .accessibilityHidden(true)
                                    }
                                    .font(.footnote)
                                    .foregroundStyle(.blue)
                                    .frame(minWidth: 44, minHeight: 44)
                                    .contentShape(Rectangle())
                                }
                                .buttonStyle(.plain)
                                .accessibilityHint("Öffnet die Auswertung je Übung")
                                Button {
                                    addingDayNote = true
                                } label: {
                                    Image(systemName: "note.text.badge.plus")
                                        .frame(width: 44, height: 44)
                                }
                                .accessibilityLabel("Tagesnotiz anlegen")
                            }
                            Rectangle()
                                .fill(Color.secondary.opacity(0.6))
                                .frame(height: 3)
                                .accessibilityHidden(true)
                        }
                        .padding(.vertical, 4)
                        LazyVStack(alignment: .leading, spacing: 16) {
                            ForEach(days) { day in
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack {
                                        Text(Self.trainingDayFormatter.string(from: day.date))
                                            .font(.headline)
                                        Spacer()
                                        Button {
                                            noteDay = NoteDay(date: day.date)
                                        } label: {
                                            Image(systemName: day.noteText.isEmpty ? "square.and.pencil" : "note.text")
                                                .frame(width: 44, height: 44)
                                        }
                                        .accessibilityLabel(day.noteText.isEmpty ? "Tageskommentar hinzufügen" : "Tageskommentar bearbeiten")
                                    }
                                    if !day.rows.isEmpty {
                                        VStack(spacing: 0) {
                                            ForEach(day.rows) { row in
                                                if row.exerciseName != nil {
                                                    Button {
                                                        editingTraining = entries.first {
                                                            $0.persistentModelID == row.id && !$0.isDeleted
                                                        }
                                                    } label: {
                                                        DayTrainingRow(row: row)
                                                    }
                                                    .buttonStyle(.plain)
                                                } else {
                                                    DayTrainingRow(row: row)
                                                }
                                            }
                                        }
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 4)
                                        .background(.background, in: RoundedRectangle(cornerRadius: 16))
                                    }
                                    if !day.noteText.isEmpty {
                                        Text(day.noteText).font(.callout).textSelection(.enabled)
                                    }
                                }
                            }
                        }
                    }
                }
                .padding()
                .frame(maxWidth: 1000)
                .frame(maxWidth: .infinity)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button("Einstellungen", systemImage: "gearshape") { showingSettings = true }
                    Button("Hilfe", systemImage: "questionmark.circle") { showingHelp = true }
                }
            }
            .sheet(isPresented: $showingExercise) { ExerciseEditor() }
            .sheet(item: $noteDay) { day in TrainingDayNoteEditor(date: day.date) }
            .sheet(isPresented: $addingDayNote) { TrainingDayNoteEditor(date: Date(), allowsDateSelection: true) }
            .sheet(isPresented: $showingHelp) { HelpView() }
            .sheet(isPresented: $showingSettings) { SettingsView() }
            .sheet(item: $quickTrainingExercise) { exercise in
                TrainingEditor(exercise: exercise)
            }
            .sheet(item: $editingTraining) { entry in
                if let exercise = entry.exercise {
                    TrainingEditor(exercise: exercise, entry: entry)
                }
            }
            .sheet(isPresented: $showingExerciseOrder) { ExerciseOrderEditor(exercises: exercises) }
        }
        .tint(.blue)
    }
}

private struct ExerciseTrainingDaysView: View {
    let days: [TrainingDayDisplay]

    var body: some View {
        let counts = TrainingDayDisplay.dayCountsByExercise(in: days)
        Group {
            if counts.isEmpty {
                ContentUnavailableView("Noch keine Trainingstage", systemImage: "calendar")
            } else {
                List(counts) { exercise in
                    LabeledContent {
                        Text(exercise.count, format: .number)
                            .monospacedDigit()
                            .accessibilityLabel(exercise.count == 1 ? "1 Trainingstag" : "\(exercise.count) Trainingstage")
                    } label: {
                        Text(exercise.name)
                    }
                }
            }
        }
        .navigationTitle("Trainingstage je Übung")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct GoalCard: View {
    @Environment(\.self) private var environment
    let exercise: Exercise
    let latestTraining: TrainingDayDisplay.Row?
    let latestStrengthTraining: TrainingDayDisplay.Row?
    private var compact: Bool { UIDevice.current.userInterfaceIdiom == .phone }

    private var hasTarget: Bool {
        switch exercise.activityType {
        case .strength:
            exercise.targetWeight != nil
        case .sets:
            !(exercise.targetDescription ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case .other:
            false
        }
    }

    private var targetText: String {
        if exercise.activityType.usesWeights {
            return exercise.targetWeight.map { TrainingFormat.weight($0) } ?? "–"
        }
        guard let target = exercise.targetDescription, !target.isEmpty else { return "–" }
        return target
    }

    private func progressTextColor(for progress: Double) -> Color {
        guard progress > 0.5 else { return .primary }

        let targetGreen = environment.colorScheme == .dark
            ? Color(red: 0.18, green: 0.78, blue: 0.35)
            : Color(red: 0.05, green: 0.40, blue: 0.20)
        let green = targetGreen.resolve(in: environment)
        let fraction = Float(min((progress - 0.5) * 2, 1))
        var color = Color.primary.resolve(in: environment)
        color.linearRed = color.linearRed * (1 - fraction) + green.linearRed * fraction
        color.linearGreen = color.linearGreen * (1 - fraction) + green.linearGreen * fraction
        color.linearBlue = color.linearBlue * (1 - fraction) + green.linearBlue * fraction
        return Color(color)
    }

    private func header(progress: Double?, result: String? = nil) -> some View {
        HStack(spacing: 8) {
            VStack(alignment: .leading, spacing: 2) {
                Text(exercise.name)
                    .font(.headline)
                    .lineLimit(1)
                    .fixedSize(horizontal: result != nil, vertical: false)
                if exercise.isHiddenFromHome {
                    Label("Ausgeblendet", systemImage: "eye.slash")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.secondary.opacity(0.1), in: Capsule())
                        .accessibilityLabel("Auf Startseite ausgeblendet")
                }
            }
            Spacer(minLength: 4)
            if let result {
                Text(result)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .fixedSize()
                    .accessibilityLabel("Letztes Training: \(result)")
            }
            if let progress {
                Text(progress, format: .percent.precision(.fractionLength(0)))
                    .font(.title3.bold())
                    .monospacedDigit()
                    .foregroundStyle(progressTextColor(for: progress))
                    .layoutPriority(1)
                if progress >= 1 {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.green)
                        .accessibilityLabel("Ziel erreicht")
                }
            }
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.trailing, 44)
        .frame(minHeight: 44)
    }

    var body: some View {
        let strengthGoal = exercise.activityType.usesWeights && hasTarget
        let resultTraining = strengthGoal ? latestStrengthTraining : latestTraining
        let progress = strengthGoal ? latestStrengthTraining?.progress(toward: exercise.targetWeight) : nil
        VStack(alignment: .leading, spacing: compact ? 4 : 8) {
            if let result = resultTraining?.cardResultText, !hasTarget || strengthGoal {
                ViewThatFits(in: .horizontal) {
                    header(progress: progress, result: result)
                    VStack(alignment: .leading, spacing: compact ? 4 : 8) {
                        header(progress: progress)
                        Text(result)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                            .accessibilityLabel("Letztes Training: \(result)")
                    }
                }
            } else {
                header(progress: progress)
            }
            if let progress {
                ProgressView(value: min(progress, 1))
                    .tint(progress >= 1 ? .green : .blue)
            }
            if !compact {
                HStack(spacing: 8) {
                    if hasTarget {
                        Text("Ziel: \(targetText)")
                        if !strengthGoal {
                            Text("Erreicht: \(exercise.latestEntryForCurrentType?.workingGroup?.valueText(for: exercise.activityType) ?? "–")")
                        }
                    } else {
                        Text(exercise.activityType.title)
                    }
                    Spacer(minLength: 0)
                    let date = hasTarget && !strengthGoal ? exercise.latestEntryForCurrentType?.date : resultTraining?.date
                    if let date {
                        Text(date, format: .dateTime.day(.twoDigits).month(.twoDigits).year(.twoDigits))
                            .accessibilityLabel("Letztes Training")
                            .accessibilityValue(date.formatted(date: .long, time: .omitted))
                    } else if hasTarget {
                        Text("–").accessibilityLabel("Noch kein Training")
                    } else {
                        Text("Noch kein Training")
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, compact ? 8 : 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background, in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct DayTrainingRow: View {
    let row: TrainingDayDisplay.Row
    @ScaledMetric(relativeTo: .subheadline) private var effortColumnWidth: CGFloat = 26

    private var effortBadge: some View {
        Text(row.effort?.symbol ?? "")
            .font(.system(.subheadline, design: .monospaced).weight(.semibold))
            .foregroundStyle(row.effort?.displayColor ?? Color.secondary)
            .frame(width: effortColumnWidth)
            .accessibilityLabel(row.effort?.title ?? "")
            .accessibilityHidden(row.effort == nil)
    }

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 6) {
            Text(row.exerciseName ?? "Unbekannte Übung")
                .fontWeight(.medium)
                .lineLimit(1)
            Spacer(minLength: 4)
            switch row.details {
            case let .freeText(summary):
                effortBadge
                Text(summary)
                    .multilineTextAlignment(.trailing)
                    .lineLimit(2)
            case let .workingGroup(prescription, value):
                effortBadge
                Text("\(prescription) @")
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                Text(value)
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .layoutPriority(1)
            case let .missingWorkingGroup(usesWeights):
                Text(usesWeights ? "Kein Arbeitsgewicht" : "Keine Arbeitsgruppe").foregroundStyle(.secondary)
            }
        }
        .font(.subheadline)
        .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
        .contentShape(Rectangle())
    }
}

struct TrainingSummary: View {
    let entry: TrainingEntry
    @ScaledMetric(relativeTo: .subheadline) private var effortColumnWidth: CGFloat = 26

    var body: some View {
        ForEach(entry.sortedGroups, id: \.id) { group in
            if entry.activityType.usesSets {
                HStack(alignment: .firstTextBaseline) {
                    Text(group.isWorking ? entry.effort?.symbol ?? "" : "")
                        .font(.system(.subheadline, design: .monospaced).weight(.semibold))
                        .foregroundStyle(entry.effort?.displayColor ?? Color.secondary)
                        .frame(width: effortColumnWidth)
                        .accessibilityLabel(entry.effort?.title ?? "")
                        .accessibilityHidden(!group.isWorking || entry.effort == nil)
                    Text(group.prescription)
                    Spacer()
                    Image(systemName: "target")
                        .foregroundStyle(.blue)
                        .frame(width: 18)
                        .opacity(group.isWorking ? 1 : 0)
                        .accessibilityLabel(entry.activityType.workingTitle)
                        .accessibilityHidden(!group.isWorking)
                    Text(group.valueText(for: entry.activityType))
                        .fontWeight(.medium)
                        .monospacedDigit()
                        .fixedSize(horizontal: entry.activityType.usesWeights, vertical: true)
                }
                .font(.subheadline)
            } else {
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text(group.id == entry.sortedGroups.first?.id ? entry.effort?.symbol ?? "" : "")
                        .font(.system(.subheadline, design: .monospaced).weight(.semibold))
                        .foregroundStyle(entry.effort?.displayColor ?? Color.secondary)
                        .frame(width: effortColumnWidth)
                        .accessibilityLabel(entry.effort?.title ?? "")
                        .accessibilityHidden(group.id != entry.sortedGroups.first?.id || entry.effort == nil)
                    Text(group.prescription)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(group.detailText ?? "")
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .font(.subheadline)
                .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

struct ExerciseDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    let exercise: Exercise
    @State private var editingExercise = false
    @State private var addingTraining = false
    @State private var editingEntry: TrainingEntry?
    @State private var importingTrainings = false
    @State private var pendingImportResult: String?
    @State private var exportingTrainings = false
    @State private var activeAlert: DetailAlert?

    var body: some View {
        List {
            Section {
                LabeledContent("Übungstyp", value: exercise.activityType.title)
                if exercise.activityType.usesWeights, let target = exercise.targetWeight {
                    LabeledContent("Zielgewicht", value: TrainingFormat.weight(target))
                }
                if exercise.activityType == .sets, let target = exercise.targetDescription, !target.isEmpty {
                    LabeledContent("Ziel", value: target)
                }
                if let progress = exercise.progress {
                    LabeledContent("Aktueller Fortschritt") {
                        Text(progress, format: .percent.precision(.fractionLength(0)))
                    }
                }
                if let latest = exercise.latestEntryForCurrentType {
                    LabeledContent("Erreicht") {
                        VStack(alignment: .trailing, spacing: 2) {
                            Text(exercise.activityType.usesSets
                                 ? (latest.workingGroup?.summary(for: exercise.activityType) ?? "–")
                                 : latest.freeTextSummary)
                                .multilineTextAlignment(.trailing)
                                .fixedSize(horizontal: false, vertical: true)
                            Text(latest.date, format: .dateTime.day(.twoDigits).month(.twoDigits).year())
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .accessibilityLabel("Datum des erreichten Werts")
                                .accessibilityValue(latest.date.formatted(date: .long, time: .omitted))
                        }
                    }
                }
                Toggle("Einblenden auf Startseite", isOn: Binding(
                    get: { !exercise.isHiddenFromHome },
                    set: { changeHomeVisibility(!$0) }
                ))
                Button("Training erfassen", systemImage: "plus.circle.fill") { addingTraining = true }
            }
            if exercise.activityType == .strength {
                Section("Trainingsverlauf") {
                    TrainingProgressView(exercise: exercise)
                }
            }
            Section {
                if exercise.trainingEntries.isEmpty {
                    Text("Erfasse dein erstes Training.").foregroundStyle(.secondary)
                }
                ForEach(exercise.sortedEntries, id: \.id) { entry in
                    Button {
                        editingEntry = entry
                    } label: {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text(entry.date, format: .dateTime.day().month(.wide).year())
                                    .font(.headline)
                                if entry.activityType != exercise.activityType {
                                    Spacer()
                                    Text(entry.activityType.title).font(.caption).foregroundStyle(.secondary)
                                }
                            }
                            TrainingSummary(entry: entry)
                        }
                        .foregroundStyle(.primary)
                        .padding(.vertical, 6)
                    }
                    .swipeActions(allowsFullSwipe: false) {
                        Button("Training löschen", role: .destructive) { activeAlert = .deleteTraining(entry) }
                    }
                }
            } header: {
                if exercise.activityType != .strength {
                    Text("Trainingsverlauf")
                }
            }
        }
        .navigationTitle(exercise.name)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button("Übung bearbeiten", systemImage: "pencil") { editingExercise = true }
                    if exercise.activityType == .strength {
                        Button("Krafttrainings importieren (CSV)", systemImage: "square.and.arrow.down") { importingTrainings = true }
                        Button("Krafttrainings exportieren (CSV)", systemImage: "square.and.arrow.up") { exportingTrainings = true }
                    }
                    Button("Übung löschen", systemImage: "trash", role: .destructive) { activeAlert = .deleteExercise }
                } label: {
                    Label("Übungsaktionen", systemImage: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $editingExercise) { ExerciseEditor(exercise: exercise) }
        .sheet(isPresented: $importingTrainings, onDismiss: {
            guard let result = pendingImportResult else { return }
            pendingImportResult = nil
            activeAlert = .importResult(result)
        }) {
            TrainingCSVImportView(exercise: exercise) { pendingImportResult = $0 }
        }
        .sheet(isPresented: $exportingTrainings) { TrainingExportView(exercise: exercise) }
        .sheet(isPresented: $addingTraining) { TrainingEditor(exercise: exercise) }
        .sheet(item: $editingEntry) { entry in TrainingEditor(exercise: exercise, entry: entry) }
        .alert(activeAlert?.title ?? "", isPresented: Binding(
            get: { activeAlert != nil },
            set: { if !$0 { activeAlert = nil } }
        ), presenting: activeAlert) { alert in
            switch alert {
            case .deleteTraining(let entry):
                Button("Abbrechen", role: .cancel) {}
                Button("Training löschen", role: .destructive) { deleteEntry(entry) }
            case .deleteExercise:
                Button("Abbrechen", role: .cancel) {}
                Button("Nur auf Startseite ausblenden") { changeHomeVisibility(true, closeAfterSave: true) }
                Button("Übung und alle Trainings löschen", role: .destructive) { deleteExercise() }
            case .error, .importResult:
                Button("OK", role: .cancel) {}
            }
        } message: { alert in
            Text(alert.message)
        }
    }

    private enum DetailAlert {
        case deleteTraining(TrainingEntry)
        case deleteExercise
        case error(String)
        case importResult(String)

        var title: String {
            switch self {
            case .deleteTraining: "Training löschen?"
            case .deleteExercise: "Übung löschen oder ausblenden?"
            case .error: "Speichern fehlgeschlagen"
            case .importResult: "Import abgeschlossen"
            }
        }

        var message: String {
            switch self {
            case .deleteTraining: "Der Trainingseintrag mit seinen Sätzen wird gelöscht. Die Übung und ihre Standardsätze bleiben erhalten."
            case .deleteExercise: "Beim Löschen werden die Übung, alle zugehörigen Trainings und Standardsätze dauerhaft entfernt. Beim Ausblenden bleibt alles erhalten; nur die Karte verschwindet von der Startseite."
            case .error(let message), .importResult(let message): message
            }
        }
    }

    private func changeHomeVisibility(_ hidden: Bool, closeAfterSave: Bool = false) {
        do {
            try exercise.setHiddenFromHome(hidden, in: modelContext)
            if closeAfterSave { dismiss() }
        } catch {
            activeAlert = .error(error.localizedDescription)
        }
    }

    private func deleteExercise() {
        modelContext.delete(exercise)
        do {
            try modelContext.save()
            dismiss()
        } catch {
            modelContext.rollback()
            activeAlert = .error(error.localizedDescription)
        }
    }

    private func deleteEntry(_ entry: TrainingEntry) {
        do {
            try entry.deleteKeepingExercise(in: modelContext)
        } catch {
            activeAlert = .error(error.localizedDescription)
        }
    }
}

private struct HelpView: View {
    @Environment(\.dismiss) private var dismiss

    private var version: String {
        Bundle.main.object(forInfoDictionaryKey: "TrainuvoInternalVersion") as? String ?? "–"
    }

    private var build: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "–"
    }

    private var externalVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "–"
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("Version \(externalVersion) (\(build)), v\(version)")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Section("Trainuvo") {
                    Text("Lege über den Stift neben „Übungen“ eine Übung mit optionalem Zielgewicht an. Das Plus auf einer Zielkarte öffnet sofort die Trainingserfassung. Antippen der Karte öffnet den Verlauf. Einstellungen und Hilfe stehen oben rechts.")
                }
                Section("CSV-Import und -Export") {
                    Text("Exportiere alle Kraftübungen über Einstellungen → Krafttrainings exportieren (CSV) oder nur eine Übung über deren Menü … → Krafttrainings exportieren (CSV). Wähle Monat oder Von–Bis und Krafttrainings (CSV). Der Dateiname ist änderbar, Standard Trainuvo_Export.csv.")
                    Text("Das gemeinsame Format lautet Training-ID;Übung;Datum;Satzgruppe;Sätze;Gewicht;Arbeitsgruppe;Bewertung;Tagesnotiz. Eine Zeile je Satzgruppe, gleiche ID für ein Training. Aufwärmgruppen einschließlich 0 kg, Reihenfolge, Arbeitsgruppe und Bewertung bleiben erhalten. Datum TT.MM.JJJJ; Nummerierung ab 1, genau eine Arbeitsgruppe mit ja, sonst nein. Gewicht ohne kg, Dezimalkomma/-punkt; Bewertung leer oder --, -, o, +, ++.")
                    Text("Tagesnotizen gelten für alle Übungen eines Kalendertags. Der Export enthält sie nur in der ersten Zeile des Tages; reine Notiztage haben nur Datum und Tagesnotiz. Einzelexporte enthalten Notizen zu den exportierten Trainingstagen. Beim Import werden identische Notizen übersprungen, neue auch ohne Training übernommen. Bei unterschiedlichen Notizen entscheidest du ausdrücklich, welche Notiz importiert oder ob die vorhandene behalten wird. Ältere CSV-Dateien ohne Notizspalte bleiben lesbar.")
                    Text("Importiere eine Übung über deren Menü … → Krafttrainings importieren (CSV) oder mehrere Übungen in Einstellungen → Krafttrainings importieren (CSV). Prüfe Übungszuordnung und Vorschau. Neue Übungen werden nur nach entsprechender Auswahl angelegt, ohne Ziele und Vorlagen. Abweichende Namen beim Einzelimport müssen bestätigt werden. Das alte Vier-Spalten-Format bleibt lesbar; dort ist jede Zeile eine Arbeitsgruppe.")
                    Text("Identische Trainings werden übersprungen; Abweichungen musst du ausdrücklich als zusätzliche Trainings auswählen. Bei Dateifehlern wird nichts importiert. Erst der bestätigte Import speichert, Abbrechen verwirft die Vorschau. Die Schaltfläche Importieren bleibt unten sichtbar und ist ohne ausgewählte Trainings oder Notizen deaktiviert. UTF-8 oder UTF-16 mit BOM; maximal 2 MB und 10.000 Datenzeilen. CSV enthält keine Ziele, Vorlagen, Satzhäkchen oder Uhrzeiten und ist kein vollständiges Backup. Importierte Trainings erhalten am jeweiligen Tag lokal 12 Uhr.")
                }
                Section("Sätze abhaken") {
                    Text("Bei Krafttraining und Satzübungen findest du in der Trainingserfassung ein Kästchen je Satz direkt in der Zeile: eines bei 1 × 5, drei bei 3 × 5 und fünf bei 5 × 5 oder 5 × 3. Tippe zum Abhaken oder erneuten Freigeben. Bei mehr als fünf Sätzen kannst du die Kästchen seitlich scrollen.")
                    Text("Speichern übernimmt die Häkchen mit dem Training; Abbrechen verwirft deine Änderungen. Neue Trainings starten ohne Häkchen. Vorhandene Trainings werden nicht automatisch als erledigt markiert. Bei Freitext ohne eindeutige Angabe Sätze × Wiederholungen und beim Typ Andere gibt es keine Kästchen. Der Abhakstatus ändert weder die Satzvorgabe noch die Gewichte oder den Zielfortschritt.")
                }
                Section("Übungen aus- und einblenden") {
                    Text("Auch bei „Übung löschen“ kannst du stattdessen „Nur auf Startseite ausblenden“ wählen. Diese Auswahl erhält alle Trainings. Nur „Übung und alle Trainings löschen“ entfernt die Übung samt Trainings und Standardsätzen dauerhaft.")
                    Text("Öffne eine Zielkarte und schalte „Einblenden auf Startseite“ direkt über „Training erfassen“ aus. Übung, Ziel, Vorlagen und alle bisherigen Trainings bleiben erhalten. In der Tagesübersicht und in Exporten bleiben diese Trainings sichtbar.")
                    Text("Über den Stift neben Übungen aktivierst du „Ausgeblendete Übungen anzeigen“. Zusätzlich angezeigte, ausgeblendete Karten tragen unter dem Namen die Kennzeichnung „Ausgeblendet“ mit durchgestrichenem Auge. Öffne die gewünschte Karte und schalte „Einblenden auf Startseite“ wieder ein. Die Einstellung pro Übung wird über iCloud abgeglichen.")
                }
                Section("Übungen sortieren") {
                    Text("Tippe auf der Startseite neben „Übungen“ auf den Stift und dann auf „Übungen sortieren“. Ziehe die Übungen an den Griffen in die gewünschte Reihenfolge und tippe auf „Speichern“. Neue Übungen werden am Ende angefügt.")
                }
                Section("Übungstypen und Freitext") {
                    Text("Du wählst Krafttraining, Satzübung oder Andere. Krafttraining verwendet kg. Satzübungen bieten dieselben Satzgruppen und eine Arbeitsgruppe, rechts trägst du freie Angaben ohne feste Einheit ein, zum Beispiel bei Klimmzügen oder Liegestützen. Ein optionales Ziel ist ebenfalls Freitext und wird ohne Prozentberechnung angezeigt.")
                    Text("Bei Andere hat jede Trainingseinheit zwei freie Felder: etwa links 200 W und rechts 30 min. Mindestens eines muss ausgefüllt sein. Weitere Einheiten ergänzt du über „Trainingseinheit hinzufügen“. Neue Einträge übernehmen passende Vorlagen oder starten mit zwei leeren Feldern und normaler Tastatur. Bisherige Typen Ergometer, Schwimmen und Joggen werden als Andere weitergeführt; ihre Texte bleiben erhalten.")
                    Text("Jeder Eintrag behält seinen gespeicherten Übungstyp. Wenn du den Typ der Übung später änderst, lassen sich ältere Trainings weiterhin in ihrer ursprünglichen Form öffnen.")
                }
                Section("Vorlagen für Freitextübungen") {
                    Text("Öffne die Übung und wähle „Übung bearbeiten“. Unter „Vorlagen für Trainingseinheiten“ kannst du mehrere Einheiten mit zwei freien Feldern vorgeben, umordnen und entfernen. Du kannst nur links, nur rechts oder beide Felder vorbelegen. Neue Trainings übernehmen beide Angaben zum Anpassen.")
                    Text("Die Vorlagen werden je Übungstyp gespeichert. Ein Wechsel des Übungstyps erhält die Vorlagen der anderen Typen. Vorhandene Trainings behalten ihre eigenen Texte.")
                }
                Section("Standardsätze pro Übung") {
                    Text("Öffne die Übung und wähle im Menü … „Übung bearbeiten“. Hinterlege die Satzgruppen in Trainingsreihenfolge, zum Beispiel 1 × 5, 1 × 5, 3 × 5, 1 × 5. Mit den Pfeilen verschiebst du Gruppen. Markiere eine Gruppe als Arbeitsgewicht bzw. bei Satzübungen als Arbeitsgruppe.")
                    Text("Neue Trainings übernehmen die Standardsätze samt Arbeitsgruppen-Markierung. Bei Krafttraining ergänzt du kg, bei Satzübungen freie Angaben rechts. Änderungen an den Standardsätzen gelten für künftige Trainings.")
                }
                Section("Sätze und Gewichte") {
                    Text("Oben in der Trainingserfassung steht der Übungsname als eigene Überschrift. Er bleibt auch beim Scrollen und bei geöffneter Tastatur sichtbar. Das Datum wählst du separat darunter.")
                    Text("Bei einem neuen Training wird das erste kg-Feld automatisch aktiviert. Die numerische Tastatur öffnet sich mit „Fertig“ zum Schließen. Bestehende Trainings öffnen sich zum Bearbeiten ohne automatischen Tastaturstart.")
                    Text("Das Datum steht unter den Satzgruppen bzw. Trainingseinheiten und der Bewertung. Es ist mit heute vorbelegt und kann zum Nachtragen geändert werden. Die Erfassung zeigt jede Satzgruppe in einer Zeile: Arbeitsgewicht-Markierung, Sätze, Satzauswahl und kg. Tippe auf die Zielscheibe bzw. den Kreis, um die Arbeitsgruppe zu wählen. Über den Pfeil kannst du die Vorauswahl öffnen oder eine Gruppe entfernen. Entfernen geht auch durch Wischen nach links.")
                    Text("Jede Satzgruppe enthält Sätze und Wiederholungen sowie ein Gewicht. Wähle 1 × 3, 1 × 5, 3 × 5, 3 × 3 oder 5 × 3 oder gib eigenen Text wie 1 × 5 oder 5/5/4 ein.")
                    Text("Erfasse zum Beispiel 1 × 5 mit 50 kg, 1 × 5 mit 70 kg und 3 × 5 mit 100 kg. Markiere genau eine Gruppe als Arbeitsgewicht. Sie bestimmt den Zielfortschritt. Im Verlauf steht das Zielscheiben-Symbol links neben dem Arbeitsgewicht. Die Gewichte sind rechtsbündig untereinander angeordnet.")
                }
                Section("Training bewerten") {
                    Text("Bei jedem Übungstyp kannst du unter den Sätzen bzw. Trainingseinheiten die Bewertung direkt antippen: -- Sehr schwer, - Schwer, o Neutral, + Leicht oder ++ Sehr leicht. Schwere Bewertungen sind rot, neutrale grau und leichte grün. -- und ++ verwenden die dunklere Farbstufe. Unter „Bewertung (sehr schwer ... sehr leicht)“ stehen nur die fünf Symbole ohne Einzelbeschriftungen. Die gewählte Fläche hat einen kräftigen Rahmen in ihrer Farbe. VoiceOver nennt weiterhin die Bedeutung. Die Bewertung gilt für den gesamten Trainingseintrag. In Tagesübersicht und Verlauf steht das Symbol links vor den Sätzen der Arbeitsgruppe bzw. vor der ersten freien Trainingseinheit.")
                    Text("Jedes neue Training beginnt ohne ausgewählte Bewertung. Beim Bearbeiten kannst du die Bewertung nachtragen oder ändern. Über das X neben der Bewertungsüberschrift entfernst du sie wieder.")
                }
                Section("Trainings") {
                    Text("Die Startseite fasst Trainings nach Kalendertag zusammen. Die Überschrift zeigt zuerst den Wochentag und danach das kurze Datum, zum Beispiel Mittwoch, 18.11.2026. Jede Zeile zeigt Übungsname, Sätze und Wiederholungen sowie das Arbeitsgewicht, zum Beispiel Kniebeuge 3 × 5 @ 60 kg. Eine Bewertung steht links vor den Sätzen. Aufwärmgruppen bleiben im Übungsdetail sichtbar.")
                    Text("Wenn eine Übung an einem Tag mehrfach erfasst wurde, erscheint pro Trainingseintrag eine Zeile. Die Zeilen folgen deiner Übungsreihenfolge. Tippe auf eine Tageszeile, um genau diesen Trainingseintrag zu bearbeiten oder zu löschen. Den vollständigen Verlauf öffnest du über die Zielkarte der Übung.")
                }
                Section("Trainings löschen") {
                    Text("Tippe auf der Startseite auf eine Trainingszeile oder öffne im Übungsverlauf einen Eintrag. Unten findest du „Dieses Training löschen“. Bestätige die Löschung. Alternativ kannst du im Trainingsverlauf nach links wischen und „Training löschen“ wählen. Die Übung, ihre Standardsätze und andere Trainings bleiben erhalten, auch beim Löschen des letzten Trainings. Eine Übung löschst du über das separate Menü … und „Übung löschen“.")
                }
                Section("Gewichtsverlauf") {
                    Text("In der Übungsansicht zeigt Krafttraining oberhalb des Verlaufs ein Diagramm des Arbeitsgewichts. Wähle 1 Monat, 3 Monate, 6 Monate, 1 Jahr oder Alles. Voreingestellt ist 1 Monat bis heute. Pro Tag zeigt die blaue Linie das höchste Arbeitsgewicht; Aufwärmgruppen werden nicht ausgewertet. Die Gewichtsskala passt sich den sichtbaren Werten an. Die grüne gestrichelte Linie zeigt das Zielgewicht. Liegt das Ziel außerhalb der Skala, zeigt ein Pfeil neben der Zielangabe die Richtung.")
                    Text("Tippe auf das Diagramm: Unterhalb erscheinen Datum, Satzvorgabe, Arbeitsgewicht und Bewertung aller Trainings des ausgewählten Tages. Verschiedene Satzvorgaben wie 3×3 und 3×5 sind dadurch unterscheidbar. VoiceOver kann die Trainingstage mit der Anpassungsgeste auswählen. Satzübungen und Andere erhalten kein Gewichtsdiagramm. Die Auswertung verändert keine Trainingsdaten.")
                }
                Section("Fortschritt und Verlauf") {
                    Text("Auf dem iPhone zeigen Übungskarten kompakt den Namen, beim Krafttraining mit Ziel und Training den Prozentwert und einen schmalen Fortschrittsbalken. Das Plus öffnet weiterhin direkt die Trainingserfassung. Ziel, erreichter Wert und Datum stehen in der Übungsansicht; bei „Erreicht“ stehen die Sätze der Arbeitsgruppe mit Gewicht bzw. bei freien Einheiten beide Angaben. Das Datum des letzten Trainings steht direkt darunter. Auf dem iPad bleiben die zusätzlichen Karteninfos sichtbar. Ein grünes Häkchen markiert erreichte Ziele.")
                    Text("Der Fortschritt ergibt sich aus dem Arbeitsgewicht des zeitlich letzten Trainings geteilt durch das aktuelle Zielgewicht. 60 kg bei einem Ziel von 100 kg ergeben 60 %. Bei gleichem Trainingsdatum gilt der zuletzt angelegte Eintrag.")
                    Text("Beim Erfassen ist heute vorausgewählt. Du kannst ältere Trainings nachtragen. Beim neuen Training werden die hinterlegten Standardsätze mit leeren Gewichtsfeldern übernommen. Ohne Standardsätze dient das letzte Training als Vorschlag. Tippe im Verlauf auf einen Eintrag zum Bearbeiten oder wische zum Löschen nach links.")
                }
                Section("Zielgewichte berechnen") {
                    Text("Öffne Einstellungen → Zielgewichte berechnen. Gib dein Körpergewicht in kg ein: Kniebeuge 100 %, Press 40 %, Kreuzheben 130 % und Bankdrücken 75 % werden direkt berechnet und mit bis zu zwei Nachkommastellen angezeigt. Komma und Punkt sind als Dezimaltrenner möglich. Lege Übungen und Zielgewichte anschließend selbst an; der Rechner ändert keine Trainingsdaten. Dein eingegebenes Körpergewicht wird auf diesem Gerät gespeichert und beim nächsten Öffnen wieder angezeigt; es wird nicht über iCloud synchronisiert. Auf der Seite findest du Florians persönliche Empfehlung und den Link zu Work it Training Hamburg.")
                }
                Section("Einstellungen und Beispieldaten") {
                    Text("Über das Zahnrad öffnest du die Einstellungen. „Beispieldaten anlegen“ ergänzt Press, Kniebeuge, Bankdrücken und Kreuzheben mit Standardsätzen und je einem Training vom 14. und 17.11.2026. Am 14.11. liegen die Arbeitsgewichte jeweils 2 kg niedriger. Die jeweils letzte Gruppe ist das Arbeitsgewicht. Gleichnamige Übungen werden wiederverwendet und identische Beispieltrainings übersprungen.")
                    Text("„Alles löschen“ entfernt nach ausdrücklicher Bestätigung alle Übungen, Trainings, Standardsätze und Tageskommentare auf diesem Gerät und nach iCloud-Abgleich auf deinen weiteren Geräten.")
                }
                Section("Export") {
                    Text("Unter Einstellungen → Krafttrainings exportieren (CSV) öffnest du den Export. Wähle Monat und Jahr oder Von–Bis. Text kopieren übernimmt einen Absatz pro Trainingstag in die Zwischenablage, mit dem neuesten Tag zuerst und in deiner Übungsreihenfolge. Die Vorschau zeigt den kopierten Text. Bei Satztypen wird nur die Arbeitsgruppe ausgegeben, bei Andere alle Einheiten mit beiden Angaben. Bewertungen stehen als Zeichen vor den Angaben.")
                    Text("Die Aktionen Text kopieren, Textdatei, Excel, Krafttrainings (CSV) und JSON stehen gemeinsam unter Export. Bei allen Dateiformaten kannst du vor dem Teilen den Dateinamen ändern. Standard ist Trainuvo_Export mit passender Dateiendung. Mit Sichern/Exportieren öffnest du das Systemmenü und kannst die Datei über In Dateien sichern speichern. Abbrechen verwirft den Dateinamendialog. JSON und Excel enthalten auch Aufwärmsätze und alle freien Trainingseinheiten. Die Dateiendung wird automatisch ergänzt.")
                }
                Section("Kommentar zum Trainingstag") {
                    Text("Über das Notiz-Plus neben Trainings kannst du eine Tagesnotiz mit frei wählbarem Datum auch ohne Training anlegen. Über das Notizsymbol neben dem Datum bearbeitest du den Kommentar dieses Tages. Er gilt für alle Übungen und erscheint unter ihnen. Abbrechen verwirft Änderungen. Löschen entfernt nur den Kommentar nach Bestätigung. Auch ohne verbleibende Trainings bleibt ein kommentierter Tag sichtbar. Die Exporte enthalten den Tageskommentar ebenfalls.")
                }
                Section("Datenspeicherung") {
                    Text("Deine Daten werden lokal gespeichert und über iCloud privat mit deinen Geräten desselben Apple-Accounts synchronisiert. Ohne Internet kannst du weiterarbeiten. Der Abgleich erfolgt zeitversetzt. Am Ende der Einstellungen findest du einen kurzen Hinweis zur iCloud-Synchronisierung.")
                }
            }
            .navigationTitle("Hilfe")
            .toolbar { Button("Fertig") { dismiss() } }
        }
    }
}
