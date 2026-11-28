import Foundation
import SwiftData
import Testing
@testable import Trainuvo

@MainActor
struct TrainingRangeDeletionTests {
    private var calendar: Calendar {
        var value = Calendar(identifier: .gregorian)
        value.timeZone = TimeZone(identifier: "Europe/Berlin")!
        return value
    }

    private func date(_ year: Int, _ month: Int, _ day: Int,
                      hour: Int = 0, minute: Int = 0, second: Int = 0) -> Date {
        calendar.date(from: DateComponents(year: year, month: month, day: day,
                                          hour: hour, minute: minute, second: second))!
    }

    private func container() throws -> ModelContainer {
        let schema = Schema([Item.self, Exercise.self, TrainingEntry.self, SetGroup.self,
                             ExerciseSetTemplate.self, TrainingDayNote.self])
        return try ModelContainer(for: schema, configurations: [
            ModelConfiguration(schema: schema, isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        ])
    }

    @discardableResult
    private func add(_ date: Date, exercise: Exercise, context: ModelContext) -> TrainingEntry {
        let entry = TrainingEntry(date: date, exercise: exercise)
        context.insert(entry)
        let group = SetGroup(position: 0, prescription: "3 × 5", weight: 50, isWorking: true)
        context.insert(group)
        entry.setGroups.append(group)
        return entry
    }

    @Test func inclusiveRangeKeepsParentsTemplatesNotesAndOutsideTrainingsAcrossTypes() throws {
        let store = try container()
        let writer = ModelContext(store)
        let strength = Exercise(name: "Kniebeuge", targetWeight: 100)
        strength.sortOrder = 3
        strength.hiddenFromHome = true
        let sets = Exercise(name: "Klimmzüge", targetWeight: nil, activityType: .sets)
        sets.targetDescription = "10 Wiederholungen"
        let other = Exercise(name: "Andere", targetWeight: nil, activityType: .other)
        for exercise in [strength, sets, other] {
            writer.insert(exercise)
            let template = ExerciseSetTemplate(position: 0, prescription: "3 × 5",
                                               isWorking: true, activityType: exercise.activityType)
            writer.insert(template)
            exercise.templates.append(template)
        }
        let before = add(date(2026, 11, 16, hour: 23, minute: 59, second: 59), exercise: strength, context: writer)
        add(date(2026, 11, 17), exercise: strength, context: writer)
        add(date(2026, 11, 18, hour: 23, minute: 59, second: 59), exercise: strength, context: writer)
        add(date(2026, 11, 18), exercise: sets, context: writer)
        add(date(2026, 11, 18), exercise: other, context: writer)
        let after = add(date(2026, 11, 19), exercise: strength, context: writer)
        writer.insert(TrainingDayNote(date: date(2026, 11, 18), text: "Erhalten", calendar: calendar))
        writer.insert(TrainingDayNote(date: date(2026, 11, 20), text: "Nur Notiz", calendar: calendar))
        try writer.save()
        let outsideIDs = Set([before.id, after.id])

        let preview = try TrainingRangeDeletion.preview(from: date(2026, 11, 17, hour: 20),
            through: date(2026, 11, 18, hour: 8), container: store, calendar: calendar)
        #expect(preview.count == 4)
        // Merely showing a preview (or cancelling afterwards) never deletes anything.
        #expect(try ModelContext(store).fetchCount(FetchDescriptor<TrainingEntry>()) == 6)
        #expect(try TrainingRangeDeletion.delete(preview, container: store) == 4)

        let reader = ModelContext(store)
        #expect(Set(try reader.fetch(FetchDescriptor<TrainingEntry>()).map(\.id)) == outsideIDs)
        #expect(try reader.fetchCount(FetchDescriptor<SetGroup>()) == 2)
        #expect(try reader.fetchCount(FetchDescriptor<ExerciseSetTemplate>()) == 3)
        #expect(try reader.fetchCount(FetchDescriptor<TrainingDayNote>()) == 2)
        let exercises = try reader.fetch(FetchDescriptor<Exercise>())
        #expect(exercises.count == 3)
        let saved = try #require(exercises.first { $0.id == strength.id })
        #expect(saved.targetWeight == 100)
        #expect(saved.sortOrder == 3)
        #expect(saved.isHiddenFromHome)
        #expect(saved.trainingEntries.count == 2)
        #expect(exercises.first { $0.id == sets.id }?.trainingEntries.isEmpty == true)
        #expect(exercises.first { $0.id == sets.id }?.targetDescription == "10 Wiederholungen")
        #expect(exercises.first { $0.id == other.id }?.trainingEntries.isEmpty == true)
    }

    @Test func localDaysUseCalendarBoundariesAcrossBothDSTChanges() throws {
        for (month, day, hours) in [(3, 29, 23), (10, 25, 25)] {
            let store = try container()
            let context = ModelContext(store)
            let exercise = Exercise(name: "Test", targetWeight: nil)
            context.insert(exercise)
            let start = date(2026, month, day)
            let end = try #require(calendar.date(byAdding: .day, value: 1, to: start))
            add(start.addingTimeInterval(-1), exercise: exercise, context: context)
            add(start, exercise: exercise, context: context)
            add(end.addingTimeInterval(-1), exercise: exercise, context: context)
            add(end, exercise: exercise, context: context)
            try context.save()
            let preview = try TrainingRangeDeletion.preview(from: start, through: start,
                                                            container: store, calendar: calendar)
            #expect(preview.range.endExclusive.timeIntervalSince(preview.range.from) == Double(hours * 3600))
            #expect(preview.count == 2)
            #expect(try TrainingRangeDeletion.delete(preview, container: store) == 2)
            #expect(try ModelContext(store).fetchCount(FetchDescriptor<TrainingEntry>()) == 2)
        }
    }

    @Test func invalidAndEmptyRangesNeverSave() throws {
        let store = try container()
        #expect(throws: TrainingRangeDeletion.DeletionError.self) {
            try TrainingRangeDeletion.preview(from: date(2026, 11, 19), through: date(2026, 11, 18),
                                              container: store, calendar: calendar)
        }
        let preview = try TrainingRangeDeletion.preview(from: date(2026, 11, 18), through: date(2026, 11, 18),
                                                        container: store, calendar: calendar)
        #expect(preview.count == 0)
        var saved = false
        #expect(try TrainingRangeDeletion.delete(preview, container: store, save: { _ in saved = true }) == 0)
        #expect(!saved)
    }

    @Test func changedPreviewIsRejectedEvenWhenCountStaysTheSame() throws {
        let store = try container()
        let context = ModelContext(store)
        let exercise = Exercise(name: "Test", targetWeight: nil)
        context.insert(exercise)
        let first = add(date(2026, 11, 18), exercise: exercise, context: context)
        try context.save()
        let preview = try TrainingRangeDeletion.preview(from: first.date, through: first.date,
                                                        container: store, calendar: calendar)
        first.exercise = nil
        context.delete(first)
        add(date(2026, 11, 18, hour: 12), exercise: exercise, context: context)
        try context.save()
        #expect(throws: TrainingRangeDeletion.DeletionError.self) {
            try TrainingRangeDeletion.delete(preview, container: store)
        }
        #expect(try ModelContext(store).fetchCount(FetchDescriptor<TrainingEntry>()) == 1)
    }

    @Test func saveFailureRollsBackAllDeletionsAndLeavesUnrelatedEditsAlone() throws {
        enum SaveError: Error { case failed }
        let store = try container()
        let context = ModelContext(store)
        context.autosaveEnabled = false
        let exercise = Exercise(name: "Test", targetWeight: 100)
        context.insert(exercise)
        add(date(2026, 11, 18), exercise: exercise, context: context)
        add(date(2026, 11, 18, hour: 12), exercise: exercise, context: context)
        try context.save()
        let preview = try TrainingRangeDeletion.preview(from: date(2026, 11, 18), through: date(2026, 11, 18),
                                                        container: store, calendar: calendar)
        exercise.name = "Noch nicht gespeichert"
        #expect(throws: SaveError.self) {
            try TrainingRangeDeletion.delete(preview, container: store, save: { _ in throw SaveError.failed })
        }
        #expect(exercise.name == "Noch nicht gespeichert")
        let reader = ModelContext(store)
        #expect(try reader.fetchCount(FetchDescriptor<TrainingEntry>()) == 2)
        #expect(try reader.fetchCount(FetchDescriptor<SetGroup>()) == 2)
        #expect(try reader.fetch(FetchDescriptor<Exercise>()).first?.name == "Test")
    }

    @Test func deletedTrainingCanBeReimportedAndSubsequentImportIsDuplicate() throws {
        let store = try container()
        let context = ModelContext(store)
        let exercise = Exercise(name: "Test", targetWeight: 100)
        context.insert(exercise)
        try context.save()
        let document = try TrainingCSV.parse(TrainingCSV.legacyHeader + "\n18.11.2026;3x5;50;o\n", calendar: calendar)
        let destinations: [String: TrainingCSVImport.Destination] = ["": .existing(exercise.id)]
        let selected = Set(document.trainings.map(\.id))
        for _ in 0..<2 {
            let result = try TrainingCSVImport.save(document, selected: selected, approvedConflicts: [],
                destinations: destinations, container: store, calendar: calendar)
            #expect(result.imported == 1)
            let preview = try TrainingRangeDeletion.preview(from: date(2026, 11, 18), through: date(2026, 11, 18),
                                                            container: store, calendar: calendar)
            #expect(try TrainingRangeDeletion.delete(preview, container: store) == 1)
        }
        _ = try TrainingCSVImport.save(document, selected: selected, approvedConflicts: [],
            destinations: destinations, container: store, calendar: calendar)
        let duplicate = try TrainingCSVImport.save(document, selected: selected, approvedConflicts: [],
            destinations: destinations, container: store, calendar: calendar)
        #expect(duplicate.imported == 0)
        #expect(duplicate.duplicates == 1)
        #expect(try ModelContext(store).fetchCount(FetchDescriptor<Exercise>()) == 1)
        #expect(try ModelContext(store).fetchCount(FetchDescriptor<TrainingEntry>()) == 1)
    }
}
