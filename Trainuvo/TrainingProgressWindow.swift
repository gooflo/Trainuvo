import Foundation

/// A bounded, continuous time window. Calendar arithmetic is used for presets;
/// elapsed seconds are used while pinching so the gesture stays continuous.
struct TrainingProgressWindow {
    enum RangeError: LocalizedError {
        case invalidRange

        var errorDescription: String? {
            "Bitte Von und Bis in der richtigen Reihenfolge und spätestens heute wählen."
        }
    }

    let start: Date
    let length: TimeInterval

    var end: Date { start.addingTimeInterval(length) }

    static func domain(firstDay: Date?, now: Date, calendar: Calendar) -> ClosedRange<Date> {
        let today = calendar.startOfDay(for: now)
        let yearAgo = TrainingProgressPeriod.year.startDate(now: now, calendar: calendar) ?? today
        let first = min(firstDay ?? yearAgo, yearAgo)
        let lower = calendar.date(byAdding: .day, value: -1, to: first) ?? first
        let upper = calendar.date(byAdding: .day, value: 1, to: today) ?? today.addingTimeInterval(86400)
        return lower...upper
    }

    static func preset(_ period: TrainingProgressPeriod, firstDay: Date?, now: Date,
                       calendar: Calendar) -> Self {
        let domain = domain(firstDay: firstDay, now: now, calendar: calendar)
        let start = period.startDate(now: now, calendar: calendar)
            ?? firstDay.flatMap { calendar.date(byAdding: .day, value: -1, to: $0) }
            ?? domain.lowerBound
        return Self(start: start, length: domain.upperBound.timeIntervalSince(start))
            .clamped(to: domain)
    }

    static func custom(from: Date, through: Date, now: Date = Date(),
                       calendar: Calendar = .current) throws -> Self {
        let first = calendar.startOfDay(for: from)
        let last = calendar.startOfDay(for: through)
        guard first <= last, last <= calendar.startOfDay(for: now),
              let end = calendar.date(byAdding: .day, value: 1, to: last), end > first else {
            throw RangeError.invalidRange
        }
        // Explicit dates are exact, including a single 23-/25-hour calendar day.
        return Self(start: first, length: end.timeIntervalSince(first))
    }

    func clamped(to domain: ClosedRange<Date>, minimumLength: TimeInterval = 7 * 86400) -> Self {
        let total = domain.upperBound.timeIntervalSince(domain.lowerBound)
        let minimum = minimumLength.isFinite && minimumLength > 0 ? minimumLength : 7 * 86400
        let duration = min(max(length.isFinite ? length : total, min(minimum, total)), total)
        let position = min(max(start, domain.lowerBound), domain.upperBound.addingTimeInterval(-duration))
        return Self(start: position, length: duration)
    }

    func zoomed(by magnification: Double, in domain: ClosedRange<Date>) -> Self {
        // A deliberately selected short range must not jump to seven days on pinch.
        let minimum = min(7 * 86400, length)
        guard magnification.isFinite, magnification > 0 else {
            return self.clamped(to: domain, minimumLength: minimum)
        }
        let duration = Self(start: start, length: length / magnification)
            .clamped(to: domain, minimumLength: minimum).length
        let center = start.addingTimeInterval(length / 2)
        return Self(start: center.addingTimeInterval(-duration / 2), length: duration)
            .clamped(to: domain, minimumLength: minimum)
    }
}
