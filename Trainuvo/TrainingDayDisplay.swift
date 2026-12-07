import Foundation
import SwiftData

struct TrainingDayDisplay: Identifiable {
    struct ExerciseDayCount: Identifiable {
        let id: PersistentIdentifier
        let name: String
        var count = 0
    }

    struct Row: Identifiable {
        enum Details: Equatable {
            case workingGroup(prescription: String, value: String)
            case freeText(String)
            case missingWorkingGroup(usesWeights: Bool)
        }

        let id: PersistentIdentifier
        let exerciseID: PersistentIdentifier?
        let exerciseName: String?
        let date: Date
        let activityType: ExerciseType
        let effort: TrainingEffort?
        let details: Details
        let cardResultText: String?
        let workingWeight: Double?

        func progress(toward targetWeight: Double?) -> Double? {
            guard let targetWeight, targetWeight > 0, let workingWeight else { return nil }
            return workingWeight / targetWeight
        }

        fileprivate init(entry: TrainingEntry, groups: [SetGroup]) {
            id = entry.persistentModelID
            exerciseID = entry.exercise?.persistentModelID
            exerciseName = entry.exercise?.name
            date = entry.date
            effort = entry.effort
            let type = entry.activityType
            activityType = type
            if !type.usesSets {
                let summary = groups.map { $0.summary(for: type) }.joined(separator: " · ")
                details = .freeText(summary)
                cardResultText = summary.isEmpty ? nil : summary
                workingWeight = nil
            } else if let group = groups.first(where: \.isWorking) {
                let value = group.valueText(for: type)
                details = .workingGroup(prescription: group.prescription, value: value)
                let summary = type.usesWeights ? value : group.summary(for: type)
                cardResultText = summary.isEmpty ? nil : summary
                workingWeight = type.usesWeights ? group.weight : nil
            } else {
                details = .missingWorkingGroup(usesWeights: type.usesWeights)
                cardResultText = nil
                workingWeight = nil
            }
        }
    }

    let date: Date
    let rows: [Row]
    let noteText: String

    var id: Date { date }

    static var groupFetch: FetchDescriptor<SetGroup> {
        // A training's group relationship can expose a group before it is readable locally.
        // Fetch persisted groups directly and use their inverse only to read the parent's identity.
        var fetch = FetchDescriptor<SetGroup>(sortBy: [SortDescriptor(\.position)])
        fetch.includePendingChanges = false
        return fetch
    }

    static func grouped(_ entries: [TrainingEntry], notes: [TrainingDayNote] = [],
                        fetchedGroups: [SetGroup]) -> [Self] {
        var groupsByEntry: [PersistentIdentifier: [SetGroup]] = [:]
        for group in fetchedGroups where !group.isDeleted {
            guard let entryID = group.entry?.persistentModelID else { continue }
            groupsByEntry[entryID, default: []].append(group)
        }

        return TrainingDaySummary.grouped(entries.filter { !$0.isDeleted }, notes: notes).map { day in
            let rows = day.entries.map { entry in
                Row(entry: entry, groups: groupsByEntry[entry.persistentModelID] ?? [])
            }
            return Self(date: day.date, rows: rows, noteText: day.noteText)
        }
    }

    static func latestRowsByExercise(in days: [Self], activityType: ExerciseType? = nil) -> [PersistentIdentifier: Row] {
        var latest: [PersistentIdentifier: Row] = [:]
        // Days and each exercise's rows within a day are already ordered newest first.
        for day in days {
            for row in day.rows {
                guard activityType == nil || row.activityType == activityType,
                      let exerciseID = row.exerciseID, latest[exerciseID] == nil else { continue }
                latest[exerciseID] = row
            }
        }
        return latest
    }

    static func dayCountsByExercise(in days: [Self]) -> [ExerciseDayCount] {
        var counts: [PersistentIdentifier: ExerciseDayCount] = [:]
        for day in days {
            var countedExercises: Set<PersistentIdentifier> = []
            for row in day.rows {
                guard let exerciseID = row.exerciseID, let name = row.exerciseName,
                      countedExercises.insert(exerciseID).inserted else { continue }
                counts[exerciseID, default: ExerciseDayCount(id: exerciseID, name: name)].count += 1
            }
        }
        return counts.values.sorted { left, right in
            if left.count != right.count { return left.count > right.count }
            return left.name.localizedStandardCompare(right.name) == .orderedAscending
        }
    }
}
