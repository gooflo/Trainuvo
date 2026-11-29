import Foundation
import Testing
@testable import Trainuvo

@MainActor
struct TrainingProgressWindowTests {
    private var calendar: Calendar {
        var value = Calendar(identifier: .gregorian)
        value.timeZone = TimeZone(identifier: "Europe/Berlin")!
        return value
    }

    private func date(_ year: Int, _ month: Int, _ day: Int) -> Date {
        calendar.date(from: DateComponents(year: year, month: month, day: day))!
    }

    @Test func presetsUseCalendarBoundariesAcrossDSTAndKeepOlderDataReachable() {
        let now = date(2026, 11, 28)
        let first = date(2023, 1, 10)
        let domain = TrainingProgressWindow.domain(firstDay: first, now: now, calendar: calendar)
        for period in TrainingProgressPeriod.allCases where period != .all {
            let window = TrainingProgressWindow.preset(period, firstDay: first, now: now, calendar: calendar)
            #expect(window.start == period.startDate(now: now, calendar: calendar))
            #expect(window.end == date(2026, 11, 29))
            #expect(domain.lowerBound < window.start)
        }
        let all = TrainingProgressWindow.preset(.all, firstDay: first, now: now, calendar: calendar)
        #expect(all.start == date(2023, 1, 9))
        #expect(all.end == domain.upperBound)
    }

    @Test func zoomPreservesCenterAndCanBeReversed() {
        let domain = date(2024, 1, 1)...date(2027, 1, 1)
        let original = TrainingProgressWindow(start: date(2026, 3, 1), length: 60 * 86400)
        let zoom = original.zoomed(by: 2, in: domain)
        #expect(zoom.length == 30 * 86400)
        #expect(zoom.start.addingTimeInterval(zoom.length / 2)
                == original.start.addingTimeInterval(original.length / 2))
        let back = zoom.zoomed(by: 0.5, in: domain)
        #expect(back.start == original.start)
        #expect(back.length == original.length)
    }

    @Test func zoomAndPanStayWithinHistoryAndSevenDayMinimum() {
        let domain = date(2025, 1, 1)...date(2026, 11, 29)
        let original = TrainingProgressWindow(start: domain.lowerBound, length: 30 * 86400)
        for factor in [0.00001, 0.5, 1, 2, 100000, .infinity, .nan, 0, -1] {
            let value = original.zoomed(by: factor, in: domain)
            #expect(value.length.isFinite)
            #expect(value.length >= 7 * 86400)
            #expect(value.start >= domain.lowerBound)
            #expect(value.end <= domain.upperBound)
        }
        let beyondEnd = TrainingProgressWindow(start: date(2030, 1, 1), length: 30 * 86400)
            .clamped(to: domain)
        #expect(beyondEnd.end == domain.upperBound)
        let beforeStart = TrainingProgressWindow(start: date(2020, 1, 1), length: 30 * 86400)
            .clamped(to: domain)
        #expect(beforeStart.start == domain.lowerBound)
    }

    @Test func emptyAndSingleDayHistoryHaveNonzeroSelectableWindows() {
        let now = date(2026, 11, 28)
        for first in [nil, Optional(now)] {
            for period in TrainingProgressPeriod.allCases {
                let window = TrainingProgressWindow.preset(period, firstDay: first, now: now, calendar: calendar)
                #expect(window.length >= 7 * 86400)
                #expect(window.start <= now)
                #expect(window.end == date(2026, 11, 29))
            }
        }
    }

    @Test func customRangeIncludesBothWholeDaysAndMayPrecedeStoredHistory() throws {
        let from = date(2020, 2, 1).addingTimeInterval(12 * 3600)
        let through = date(2020, 2, 5).addingTimeInterval(8 * 3600)
        let value = try TrainingProgressWindow.custom(from: from, through: through,
                                                      now: date(2026, 11, 28), calendar: calendar)
        #expect(value.start == date(2020, 2, 1))
        #expect(value.end == date(2020, 2, 6))
        #expect(value.length == 5 * 86400)
    }

    @Test func singleCustomDayUsesLocalCalendarIncludingDST() throws {
        for (month, day, hours) in [(3, 29, 23), (10, 25, 25), (11, 18, 24)] {
            let start = date(2026, month, day)
            let value = try TrainingProgressWindow.custom(from: start, through: start,
                                                          now: date(2026, 11, 28), calendar: calendar)
            #expect(value.start == start)
            #expect(value.length == Double(hours * 3600))
            #expect(value.end == calendar.date(byAdding: .day, value: 1, to: start))
            let domain = date(2025, 1, 1)...date(2026, 11, 29)
            let zoom = value.zoomed(by: 2, in: domain)
            #expect(zoom.start == value.start)
            #expect(zoom.length == value.length) // No jump to the ordinary seven-day minimum.
            let bounded = value.clamped(to: domain, minimumLength: value.length)
            #expect(bounded.start == value.start)
            #expect(bounded.end == value.end)
        }
    }

    @Test func customRangeRejectsReversedOrFutureDaysButIncludesAllToday() throws {
        let now = date(2026, 11, 28).addingTimeInterval(8 * 3600)
        #expect(throws: TrainingProgressWindow.RangeError.self) {
            try TrainingProgressWindow.custom(from: date(2026, 11, 28), through: date(2026, 11, 27),
                                              now: now, calendar: calendar)
        }
        #expect(throws: TrainingProgressWindow.RangeError.self) {
            try TrainingProgressWindow.custom(from: date(2026, 11, 28), through: date(2026, 11, 29),
                                              now: now, calendar: calendar)
        }
        let today = try TrainingProgressWindow.custom(from: now,
            through: date(2026, 11, 28).addingTimeInterval(23 * 3600), now: now, calendar: calendar)
        #expect(today.start == date(2026, 11, 28))
        #expect(today.end == date(2026, 11, 29))
    }
}
