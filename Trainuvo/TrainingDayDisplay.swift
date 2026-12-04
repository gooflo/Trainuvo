import Foundation
import SwiftData

struct TrainingDayDisplay: Identifiable {
    struct Row: Identifiable {
        enum Details: Equatable {
            case workingGroup(prescription: String, value: String)
            case freeText(String)
            case missingWorkingGroup(usesWeights: Bool)
        }

        let id: PersistentIdentifier
        let exerciseName: String?
        let effort: TrainingEffort?
        let details: Details

        fileprivate init(entry: TrainingEntry, groups: [SetGroup]) {
            id = entry.persistentModelID
            exerciseName = entry.exercise?.name
            effort = entry.effort
            let type = entry.activityType
            if !type.usesSets {
                details = .freeText(groups.map { $0.summary(for: type) }.joined(separator: " · "))
            } else if let group = groups.first(where: \.isWorking) {
                details = .workingGroup(prescription: group.prescription, value: group.valueText(for: type))
            } else {
                details = .missingWorkingGroup(usesWeights: type.usesWeights)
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
}
