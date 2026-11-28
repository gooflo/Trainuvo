import Foundation

/// A bounded, continuous time window. Calendar arithmetic is used for presets;
/// elapsed seconds are used while pinching so the gesture stays continuous.
struct TrainingProgressWindow {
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

    func clamped(to domain: ClosedRange<Date>) -> Self {
        let total = domain.upperBound.timeIntervalSince(domain.lowerBound)
        let duration = min(max(length.isFinite ? length : total, min(7 * 86400, total)), total)
        let position = min(max(start, domain.lowerBound), domain.upperBound.addingTimeInterval(-duration))
        return Self(start: position, length: duration)
    }

    func zoomed(by magnification: Double, in domain: ClosedRange<Date>) -> Self {
        guard magnification.isFinite, magnification > 0 else { return self.clamped(to: domain) }
        let duration = Self(start: start, length: length / magnification).clamped(to: domain).length
        let center = start.addingTimeInterval(length / 2)
        return Self(start: center.addingTimeInterval(-duration / 2), length: duration).clamped(to: domain)
    }
}
