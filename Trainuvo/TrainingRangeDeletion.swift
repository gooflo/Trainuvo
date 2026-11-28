import Foundation
import SwiftData

@MainActor
enum TrainingRangeDeletion {
    enum DeletionError: LocalizedError {
        case invalidRange
        case changedSelection

        var errorDescription: String? {
            switch self {
            case .invalidRange: "Bitte einen gültigen Zeitraum wählen: Von darf nicht nach Bis liegen."
            case .changedSelection: "Die Trainings im Zeitraum haben sich geändert. Bitte Vorschau aktualisieren und erneut bestätigen."
            }
        }
    }

    struct DayRange {
        let from: Date
        let through: Date
        let endExclusive: Date

        init(from: Date, through: Date, calendar: Calendar = .current) throws {
            let first = calendar.startOfDay(for: from)
            let last = calendar.startOfDay(for: through)
            guard first <= last,
                  let end = calendar.date(byAdding: .day, value: 1, to: last), end > last else {
                throw DeletionError.invalidRange
            }
            self.from = first
            self.through = last
            self.endExclusive = end
        }
    }

    struct Preview {
        let range: DayRange
        let trainingIDs: Set<PersistentIdentifier>
        var count: Int { trainingIDs.count }
    }

    static func preview(from: Date, through: Date, container: ModelContainer,
                        calendar: Calendar = .current) throws -> Preview {
        let range = try DayRange(from: from, through: through, calendar: calendar)
        let context = ModelContext(container)
        context.autosaveEnabled = false
        return Preview(range: range, trainingIDs: Set(try entries(in: range, context: context).map(\.persistentModelID)))
    }

    /// A separate context prevents rollback from discarding unrelated edits.
    /// The injected save operation also allows testing an atomic save failure.
    static func delete(_ preview: Preview, container: ModelContainer,
                       save: (ModelContext) throws -> Void = { try $0.save() }) throws -> Int {
        let context = ModelContext(container)
        context.autosaveEnabled = false
        do {
            let current = try entries(in: preview.range, context: context)
            guard Set(current.map(\.persistentModelID)) == preview.trainingIDs else {
                throw DeletionError.changedSelection
            }
            guard !current.isEmpty else { return 0 }
            for entry in current {
                // Same parent protection as single deletion, but one save for the whole range.
                entry.exercise = nil
                context.delete(entry) // Its owned SetGroups cascade; exercises and notes survive.
            }
            try save(context)
            return current.count
        } catch {
            context.rollback()
            throw error
        }
    }

    private static func entries(in range: DayRange, context: ModelContext) throws -> [TrainingEntry] {
        let lower = range.from
        let upper = range.endExclusive
        return try context.fetch(FetchDescriptor<TrainingEntry>(predicate: #Predicate {
            $0.date >= lower && $0.date < upper
        }))
    }
}
