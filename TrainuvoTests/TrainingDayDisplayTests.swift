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
        #expect(before.details == .missingWorkingGroup(usesWeights: true))

        writer.delete(working)
        try writer.save()
        let afterDeletion = try readRow()
        #expect(afterDeletion.id == before.id)
        #expect(afterDeletion.details == .missingWorkingGroup(usesWeights: true))
    }
}
