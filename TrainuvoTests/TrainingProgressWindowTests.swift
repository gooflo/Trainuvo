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
}
