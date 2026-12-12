import Foundation

enum TrainingProgressPeriod: Int, CaseIterable, Identifiable {
    case month = 1
    case threeMonths = 3
    case sixMonths = 6
    case year = 12
    case all = 0

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .month: "1 Monat"
        case .threeMonths: "3 Monate"
        case .sixMonths: "6 Monate"
        case .year: "1 Jahr"
        case .all: "Alles"
        }
    }

    func startDate(now: Date, calendar: Calendar) -> Date? {
        guard self != .all else { return nil }
        return calendar.date(byAdding: .month, value: -rawValue, to: calendar.startOfDay(for: now))
    }
}

/// Read-only values shared by the chart and its accessible daily details.
struct TrainingProgressDay: Identifiable {
    let date: Date
    let entries: [TrainingEntry]
    let weight: Double

    var id: Date { date }

    static func grouped(
        _ entries: [TrainingEntry],
        period: TrainingProgressPeriod,
        now: Date = Date(),
        calendar: Calendar = .current
    ) -> [TrainingProgressDay] {
        let start = period.startDate(now: now, calendar: calendar)
        let today = calendar.startOfDay(for: now)
        let valid = entries.filter { entry in
            guard entry.activityType == .strength,
                  entry.setGroups.filter(\.isWorking).count == 1,
                  let weight = entry.workingWeight, weight.isFinite, weight >= 0 else { return false }
            let day = calendar.startOfDay(for: entry.date)
            return day <= today && (start.map { day >= $0 } ?? true)
        }
        let byDay = Dictionary(grouping: valid) { calendar.startOfDay(for: $0.date) }
        return byDay.keys.sorted().map { day in
            let dailyEntries = (byDay[day] ?? []).sorted {
                if $0.date != $1.date { return $0.date < $1.date }
                if $0.createdAt != $1.createdAt { return $0.createdAt < $1.createdAt }
                return $0.id.uuidString < $1.id.uuidString
            }
            return TrainingProgressDay(
                date: day,
                entries: dailyEntries,
                weight: dailyEntries.compactMap(\.workingWeight).max() ?? 0
            )
        }
    }

    static func nearest(to date: Date, in days: [TrainingProgressDay]) -> TrainingProgressDay? {
        days.min {
            let left = abs($0.date.timeIntervalSince(date))
            let right = abs($1.date.timeIntervalSince(date))
            return left == right ? $0.date < $1.date : left < right
        }
    }

    static func weightDomain(for visibleDays: [TrainingProgressDay], target: Double?) -> ClosedRange<Double> {
        let weights = visibleDays.map(\.weight)
        let minimum = weights.min() ?? target ?? 0
        let maximum = weights.max() ?? minimum
        let padding = max(1, (maximum - minimum) * 0.1)
        return max(0, minimum - padding)...min(maximum + padding, .greatestFiniteMagnitude)
    }
}
