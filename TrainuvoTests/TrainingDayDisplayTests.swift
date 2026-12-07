import Foundation
import SwiftData
import Testing
@testable import Trainuvo

@MainActor
struct TrainingDayDisplayTests {
    @Test func trainingRemainsVisibleWhenItsWorkingGroupArrivesLater() throws {
        let schema = Schema(versionedSchema: TrainuvoSchemaV4.self)
        let container = try ModelContainer(for: schema, configurations: [
            ModelConfiguration(schema: schema, isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        ])
        let writer = ModelContext(container)
        let exercise = Exercise(name: "Kniebeuge", targetWeight: 100)
        let entry = TrainingEntry(date: .now, exercise: exercise)
        entry.effort = .okay
        let warmup = SetGroup(position: 0, prescription: "1 × 5", weight: 40, isWorking: false)
        let working = SetGroup(position: 1, prescription: "3 × 5", weight: 80, isWorking: true)
        writer.insert(exercise)
        writer.insert(entry)
        writer.insert(warmup)
        writer.insert(working)
        warmup.entry = entry
        try writer.save()

        func readRow(excluding excludedGroupID: PersistentIdentifier? = nil) throws -> TrainingDayDisplay.Row {
            let reader = ModelContext(container)
            let entries = try reader.fetch(FetchDescriptor<TrainingEntry>())
            let groups = try reader.fetch(TrainingDayDisplay.groupFetch).filter {
                $0.persistentModelID != excludedGroupID
            }
            let days = TrainingDayDisplay.grouped(entries, fetchedGroups: groups)
            let rows = try #require(days.first).rows
            #expect(rows.count == 1)
            return try #require(rows.first)
        }

        let before = try readRow()
        #expect(before.exerciseName == "Kniebeuge")
        #expect(before.details == .missingWorkingGroup(usesWeights: true))
        #expect(before.cardResultText == nil)
        #expect(before.progress(toward: 100) == nil)

        working.entry = entry
        try writer.save()
        // The training's relationship can be ahead of the independently refreshed group results.
        let duringRefresh = try readRow(excluding: working.persistentModelID)
        #expect(duringRefresh.id == before.id)
        #expect(duringRefresh.details == .missingWorkingGroup(usesWeights: true))

        let after = try readRow()
        #expect(after.id == before.id)
        #expect(after.effort == .okay)
        #expect(after.details == .workingGroup(prescription: "3 × 5", value: "80 kg"))
        #expect(after.cardResultText == "80 kg")
        #expect(after.progress(toward: 100) == 0.8)
        #expect(after.progress(toward: 0) == nil)
        #expect(before.details == .missingWorkingGroup(usesWeights: true))

        writer.delete(working)
        try writer.save()
        let afterDeletion = try readRow()
        #expect(afterDeletion.id == before.id)
        #expect(afterDeletion.details == .missingWorkingGroup(usesWeights: true))
    }

    @Test func latestCardResultsUseTheNewestEntryAndItsStoredType() throws {
        let schema = Schema(versionedSchema: TrainuvoSchemaV4.self)
        let container = try ModelContainer(for: schema, configurations: [
            ModelConfiguration(schema: schema, isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        ])
        let context = ModelContext(container)
        let date = Date()
        let strength = Exercise(name: "Übung", targetWeight: nil)
        let sets = Exercise(name: "Übung", targetWeight: nil, activityType: .sets)
        let other = Exercise(name: "Radfahren", targetWeight: nil, activityType: .other)
        let empty = Exercise(name: "Ohne Training", targetWeight: nil)
        for exercise in [strength, sets, other, empty] {
            context.insert(exercise)
        }

        func addTraining(for exercise: Exercise, date: Date, createdAt: Date, groups: [SetGroup]) {
            let entry = TrainingEntry(date: date, exercise: exercise)
            entry.createdAt = createdAt
            context.insert(entry)
            for group in groups {
                context.insert(group)
                group.entry = entry
            }
        }

        addTraining(for: strength, date: date.addingTimeInterval(-172_800), createdAt: date, groups: [
            SetGroup(position: 0, prescription: "1 × 3", weight: 95, isWorking: true)
        ])
        addTraining(for: strength, date: date, createdAt: date.addingTimeInterval(-60), groups: [
            SetGroup(position: 0, prescription: "1 × 5", weight: 70, isWorking: true)
        ])
        addTraining(for: strength, date: date, createdAt: date, groups: [
            SetGroup(position: 0, prescription: "1 × 5", weight: 40, isWorking: false),
            SetGroup(position: 1, prescription: "3 × 5", weight: 80, isWorking: true)
        ])
        addTraining(for: sets, date: date, createdAt: date, groups: [
            SetGroup(position: 0, prescription: "3 × 3", weight: 0, isWorking: true, detailText: "mit Band")
        ])
        addTraining(for: other, date: date, createdAt: date, groups: [
            SetGroup(position: 1, prescription: "", weight: 0, isWorking: false, detailText: "10 min ruhig"),
            SetGroup(position: 0, prescription: "200 W", weight: 0, isWorking: false, detailText: "30 min")
        ])
        other.activityType = .sets
        strength.activityType = .other
        addTraining(for: strength, date: date.addingTimeInterval(60), createdAt: date, groups: [
            SetGroup(position: 0, prescription: "10 min", weight: 0, isWorking: false)
        ])
        strength.activityType = .strength
        try context.save()

        let entries = try context.fetch(FetchDescriptor<TrainingEntry>())
        let groups = try context.fetch(TrainingDayDisplay.groupFetch)
        let days = TrainingDayDisplay.grouped(entries, fetchedGroups: groups)
        let latest = TrainingDayDisplay.latestRowsByExercise(in: days)
        let latestStrength = TrainingDayDisplay.latestRowsByExercise(in: days, activityType: .strength)

        #expect(latest[strength.persistentModelID]?.cardResultText == "10 min")
        #expect(latestStrength[strength.persistentModelID]?.cardResultText == "80 kg")
        #expect(latestStrength[strength.persistentModelID]?.progress(toward: 100) == 0.8)
        #expect(latest[sets.persistentModelID]?.cardResultText == "3 × 3 @ mit Band")
        #expect(latest[other.persistentModelID]?.cardResultText == "200 W – 30 min · 10 min ruhig")
        #expect(latest[empty.persistentModelID] == nil)
    }

    @Test func exerciseDayCountsDeduplicateLocalDaysAndSortExercises() throws {
        let schema = Schema(versionedSchema: TrainuvoSchemaV4.self)
        let container = try ModelContainer(for: schema, configurations: [
            ModelConfiguration(schema: schema, isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        ])
        let context = ModelContext(container)
        let hidden = Exercise(name: "Kniebeuge", targetWeight: nil)
        hidden.hiddenFromHome = true
        let press = Exercise(name: "Press", targetWeight: nil, activityType: .sets)
        let cycling = Exercise(name: "Fahrrad", targetWeight: nil, activityType: .other)
        let empty = Exercise(name: "Ohne Training", targetWeight: nil)
        for exercise in [hidden, press, cycling, empty] {
            context.insert(exercise)
        }

        let calendar = Calendar.current
        let firstDay = calendar.startOfDay(for: Date(timeIntervalSince1970: 1_767_268_800))
        let secondDay = try #require(calendar.date(byAdding: .day, value: 1, to: firstDay))
        let noteDay = try #require(calendar.date(byAdding: .day, value: 2, to: firstDay))
        let firstTraining = TrainingEntry(date: firstDay.addingTimeInterval(60), exercise: hidden)
        let lastMinute = TrainingEntry(date: secondDay.addingTimeInterval(-60), exercise: hidden)
        let notes = [TrainingDayNote(date: noteDay, text: "Pause", calendar: calendar)]
        for entry in [
            firstTraining, lastMinute,
            TrainingEntry(date: secondDay, exercise: hidden),
            TrainingEntry(date: firstDay, exercise: press),
            TrainingEntry(date: firstDay, exercise: cycling)
        ] {
            context.insert(entry)
        }
        for (position, weight) in [40.0, 60.0].enumerated() {
            let group = SetGroup(position: position, prescription: "3 × 5", weight: weight, isWorking: position == 1)
            context.insert(group)
            group.entry = firstTraining
        }
        try context.save()

        let entries = try context.fetch(FetchDescriptor<TrainingEntry>())
        let groups = try context.fetch(TrainingDayDisplay.groupFetch)
        let days = TrainingDayDisplay.grouped(entries, notes: notes, fetchedGroups: groups)
        let counts = TrainingDayDisplay.dayCountsByExercise(in: days)

        #expect(days.count == 3)
        #expect(days.count { !$0.rows.isEmpty } == 2)
        #expect(counts.map(\.name) == ["Kniebeuge", "Fahrrad", "Press"])
        #expect(counts.map(\.count) == [2, 1, 1])
        #expect(TrainingDayDisplay.dayCountsByExercise(in: days.filter { $0.rows.isEmpty }).isEmpty)
    }
}
