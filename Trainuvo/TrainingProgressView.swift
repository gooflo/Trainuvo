import SwiftUI
import Charts

struct TrainingProgressView: View {
    let exercise: Exercise
    @Environment(\.calendar) private var calendar
    @ScaledMetric(relativeTo: .body) private var chartHeight = 220.0
    @State private var period: TrainingProgressPeriod = .sixMonths
    @State private var selectedDate: Date?

    private var days: [TrainingProgressDay] {
        TrainingProgressDay.grouped(exercise.trainingEntries, period: period, calendar: calendar)
    }

    private var target: Double? {
        guard let value = exercise.targetWeight, value.isFinite, value > 0 else { return nil }
        return value
    }

    private func selectedDay(in points: [TrainingProgressDay]) -> TrainingProgressDay? {
        if let selectedDate, let match = points.first(where: { $0.date == selectedDate }) { return match }
        return points.last
    }

    var body: some View {
        let points = days
        VStack(alignment: .leading, spacing: 16) {
            Picker("Zeitraum", selection: $period) {
                ForEach(TrainingProgressPeriod.allCases) { value in
                    Text(value.title).tag(value)
                }
            }
            .pickerStyle(.menu)
            .onChange(of: period) { _, _ in selectedDate = nil }

            if points.isEmpty {
                Text("Keine Krafttrainings im gewählten Zeitraum.")
                    .foregroundStyle(.secondary)
            } else {
                weightChart(points)
                Text("Höchstes Arbeitsgewicht je Tag. Tippe auf das Diagramm für die Tagesdetails.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                if let target {
                    LabeledContent("Zielgewicht (gestrichelte Linie)", value: TrainingFormat.weight(target))
                        .font(.caption)
                }
                if let day = selectedDay(in: points) {
                    dailyDetails(day)
                }
            }
        }
        .padding(.vertical, 4)
    }

    private func xDomain(_ points: [TrainingProgressDay]) -> ClosedRange<Date> {
        let first = points.first?.date ?? Date()
        let last = points.last?.date ?? first
        // Pad even a single training day so it remains visible and selectable.
        let lower = calendar.date(byAdding: .day, value: -1, to: first) ?? first.addingTimeInterval(-86400)
        let upper = calendar.date(byAdding: .day, value: 1, to: last) ?? last.addingTimeInterval(86400)
        return lower...upper
    }

    private func weightChart(_ points: [TrainingProgressDay]) -> some View {
        let selected = selectedDay(in: points)
        let maximum = max(points.map(\.weight).max() ?? 0, target ?? 0)
        return Chart {
            ForEach(points) { day in
                LineMark(x: .value("Datum", day.date), y: .value("Arbeitsgewicht", day.weight))
                    .foregroundStyle(Color.blue)
                    .interpolationMethod(.linear)
                PointMark(x: .value("Datum", day.date), y: .value("Arbeitsgewicht", day.weight))
                    .foregroundStyle(Color.blue)
                    .symbolSize(day.id == selected?.id ? 65 : 18)
            }
            if let target {
                RuleMark(y: .value("Zielgewicht", target))
                    .foregroundStyle(Color.secondary)
                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [5, 4]))
            }
            if let selected {
                RuleMark(x: .value("Ausgewählter Tag", selected.date))
                    .foregroundStyle(Color.secondary.opacity(0.5))
                    .lineStyle(StrokeStyle(lineWidth: 1))
            }
        }
        .chartXScale(domain: xDomain(points))
        .chartYScale(domain: 0...max(1, maximum * 1.1))
        .chartXAxis {
            AxisMarks(values: .automatic(desiredCount: 3)) { _ in
                AxisGridLine()
                AxisTick()
                AxisValueLabel(format: .dateTime.day().month(.abbreviated).year(.twoDigits))
            }
        }
        .chartYAxisLabel("kg")
        .frame(height: chartHeight)
        .chartOverlay { proxy in
            GeometryReader { geometry in
                Color.clear
                    .contentShape(Rectangle())
                    .gesture(SpatialTapGesture().onEnded { tap in
                        guard let anchor = proxy.plotFrame else { return }
                        let frame = geometry[anchor]
                        guard frame.contains(tap.location),
                              let date: Date = proxy.value(atX: tap.location.x - frame.minX) else { return }
                        selectedDate = TrainingProgressDay.nearest(to: date, in: points)?.date
                    })
                    .accessibilityHidden(true)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Gewichtsverlauf, höchstes Arbeitsgewicht je Tag")
        .accessibilityValue(selected.map {
            "\($0.date.formatted(date: .long, time: .omitted)), \(TrainingFormat.weight($0.weight))"
        } ?? "")
        .accessibilityHint("Nach oben oder unten streichen, um einen anderen Trainingstag auszuwählen.")
        .accessibilityAdjustableAction { direction in
            guard let selected, let index = points.firstIndex(where: { $0.id == selected.id }) else { return }
            switch direction {
            case .increment: selectedDate = points[min(index + 1, points.count - 1)].date
            case .decrement: selectedDate = points[max(index - 1, 0)].date
            @unknown default: break
            }
        }
    }

    private func dailyDetails(_ day: TrainingProgressDay) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(day.date, format: .dateTime.weekday(.wide).day().month(.wide).year())
                .font(.subheadline.weight(.semibold))
                .accessibilityAddTraits(.isHeader)
            ForEach(day.entries, id: \.id) { entry in
                VStack(alignment: .leading, spacing: 2) {
                    if let group = entry.workingGroup {
                        Text(group.summary(for: .strength))
                            .font(.subheadline)
                    }
                    if let effort = entry.effort {
                        Text(effort.selectionTitle)
                            .foregroundStyle(effort.displayColor)
                            .font(.caption)
                    } else {
                        Text("Ohne Bewertung")
                            .foregroundStyle(.secondary)
                            .font(.caption)
                    }
                }
                .accessibilityElement(children: .combine)
            }
        }
    }
}
