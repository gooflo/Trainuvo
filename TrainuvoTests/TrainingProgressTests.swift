import Foundation
import Testing
@testable import Trainuvo

@MainActor
struct TrainingProgressTests {
    private var calendar: Calendar {
        var value = Calendar(identifier: .gregorian)
        value.timeZone = TimeZone(identifier: "Europe/Berlin")!
        return value
    }

    private func date(_ year: Int, _ month: Int, _ day: Int, hour: Int = 12) -> Date {
        calendar.date(from: DateComponents(year: year, month: month, day: day, hour: hour))!
    }

    private func entry(_ exercise: Exercise, date: Date, weight: Double, warmup: Double = 0) -> TrainingEntry {
        let value = TrainingEntry(date: date, exercise: exercise)
        value.setGroups = [
            SetGroup(position: 0, prescription: "1x5", weight: warmup, isWorking: false),
            SetGroup(position: 1, prescription: "3x5", weight: weight, isWorking: true)
        ]
        return value
    }

    @Test func dailyMaximumKeepsAllTrainingsAndTheirDetails() throws {
        let exercise = Exercise(name: "Test", targetWeight: 100)
        let first = entry(exercise, date: date(2026, 11, 18, hour: 8), weight: 50, warmup: 90)
        let second = entry(exercise, date: date(2026, 11, 18, hour: 20), weight: 55)
        second.setGroups[1].prescription = "3x3"
        second.effort = .hard
        let older = entry(exercise, date: date(2026, 11, 17), weight: 48)
        let points = TrainingProgressDay.grouped([second, older, first], period: .all,
                                                now: date(2026, 11, 28), calendar: calendar)
        #expect(points.map(\.weight) == [48, 55])
        let day = try #require(points.last)
        #expect(day.entries.map(\.id) == [first.id, second.id])
        #expect(day.entries[1].workingGroup?.prescription == "3x3")
        #expect(day.entries[1].effort == .hard)
        #expect(first.setGroups[0].weight == 90) // Warmup neither counted nor modified.
        #expect(day.date == date(2026, 11, 18, hour: 0))
    }

    @Test func calendarMonthsIncludeTheBoundaryAndAllOfToday() {
        let exercise = Exercise(name: "Test", targetWeight: nil)
        let now = date(2026, 11, 28, hour: 8)
        let values = [
            entry(exercise, date: date(2026, 5, 27), weight: 40),
            entry(exercise, date: date(2026, 5, 28, hour: 0), weight: 41),
            entry(exercise, date: date(2026, 11, 28, hour: 23), weight: 42),
            entry(exercise, date: date(2026, 11, 29), weight: 43)
        ]
        let points = TrainingProgressDay.grouped(values, period: .sixMonths, now: now, calendar: calendar)
        #expect(points.map(\.weight) == [41, 42])
        #expect(TrainingProgressDay.grouped(values, period: .all, now: now, calendar: calendar).count == 3)
        #expect(TrainingProgressPeriod.month.startDate(now: date(2026, 3, 31), calendar: calendar)
                == date(2026, 2, 28, hour: 0))
    }

    @Test func eachPeriodUsesCalendarMonths() {
        let now = date(2026, 11, 28)
        for (period, expected) in [(TrainingProgressPeriod.month, date(2026, 10, 28, hour: 0)),
                                   (.threeMonths, date(2026, 8, 28, hour: 0)),
                                   (.sixMonths, date(2026, 5, 28, hour: 0)),
                                   (.year, date(2025, 11, 28, hour: 0))] {
            #expect(period.startDate(now: now, calendar: calendar) == expected)
        }
        #expect(TrainingProgressPeriod.all.startDate(now: now, calendar: calendar) == nil)
    }

    @Test func storedTypeSurvivesExerciseTypeChangesAndInvalidGroupsAreExcluded() {
        let exercise = Exercise(name: "Test", targetWeight: nil)
        let strength = entry(exercise, date: date(2026, 11, 18), weight: 0)
        exercise.activityType = .sets
        let sets = entry(exercise, date: date(2026, 11, 19), weight: 200)
        let noWorking = entry(exercise, date: date(2026, 11, 20), weight: 50)
        noWorking.activityType = .strength
        noWorking.setGroups[1].isWorking = false
        let ambiguous = entry(exercise, date: date(2026, 11, 21), weight: 50)
        ambiguous.activityType = .strength
        ambiguous.setGroups[0].isWorking = true
        let invalid = entry(exercise, date: date(2026, 11, 22), weight: .nan)
        invalid.activityType = .strength
        let negative = entry(exercise, date: date(2026, 11, 23), weight: -1)
        negative.activityType = .strength
        let points = TrainingProgressDay.grouped([strength, sets, noWorking, ambiguous, invalid, negative],
                                                period: .all, now: date(2026, 11, 28), calendar: calendar)
        #expect(points.count == 1)
        #expect(points.first?.entries.first?.id == strength.id)
        #expect(points.first?.weight == 0)
    }

    @Test func nearestDayHandlesEmptySingleAndTiedDistances() {
        let exercise = Exercise(name: "Test", targetWeight: nil)
        let values = [entry(exercise, date: date(2026, 11, 16), weight: 40),
                      entry(exercise, date: date(2026, 11, 18), weight: 50)]
        let days = TrainingProgressDay.grouped(values, period: .all, now: date(2026, 11, 28), calendar: calendar)
        #expect(TrainingProgressDay.nearest(to: date(2026, 11, 17, hour: 0), in: days)?.id == days[0].id)
        #expect(TrainingProgressDay.nearest(to: date(2026, 11, 28), in: days)?.id == days[1].id)
        #expect(TrainingProgressDay.nearest(to: date(2026, 11, 17), in: []) == nil)
        #expect(TrainingProgressDay.nearest(to: date(2026, 11, 1), in: [days[1]])?.id == days[1].id)
    }

    @Test func localDayGroupingHandlesDaylightSavingTime() {
        let exercise = Exercise(name: "Test", targetWeight: nil)
        let values = [entry(exercise, date: date(2026, 3, 29, hour: 0), weight: 40),
                      entry(exercise, date: date(2026, 3, 29, hour: 23), weight: 45)]
        let days = TrainingProgressDay.grouped(values, period: .all, now: date(2026, 3, 30), calendar: calendar)
        #expect(days.count == 1)
        #expect(days.first?.entries.count == 2)
        #expect(days.first?.weight == 45)
    }

    @Test func weightDomainFollowsVisibleWeightsWithoutExpandingToTarget() {
        let days = [40.0, 60, 80].enumerated().map { index, weight in
            TrainingProgressDay(date: date(2026, 11, 16 + index), entries: [], weight: weight)
        }
        #expect(TrainingProgressDay.weightDomain(for: Array(days.suffix(2)), target: 200) == 58...82)
        #expect(TrainingProgressDay.weightDomain(for: Array(days.prefix(2)), target: 50) == 38...62)
    }

    @Test func weightDomainLeavesSpaceForFlatAndEmptyRanges() {
        let day = TrainingProgressDay(date: date(2026, 11, 16), entries: [], weight: 60)
        let zero = TrainingProgressDay(date: date(2026, 11, 17), entries: [], weight: 0)
        #expect(TrainingProgressDay.weightDomain(for: [day], target: nil) == 59...61)
        #expect(TrainingProgressDay.weightDomain(for: [zero], target: nil) == 0...1)
        #expect(TrainingProgressDay.weightDomain(for: [], target: 100) == 99...101)
        #expect(TrainingProgressDay.weightDomain(for: [], target: nil) == 0...1)
    }
}
