import SwiftUI
import Charts

struct TrainingProgressView: View {
    let exercise: Exercise
    @Environment(\.calendar) private var calendar
    @ScaledMetric(relativeTo: .body) private var chartHeight = 220.0
    @State private var period: TrainingProgressPeriod? = .sixMonths
    @State private var editingCustomRange = false
    @State private var customStart: Date?
    @State private var hasInitialized = false
    @State private var selectedDate: Date?
    @State private var scrollPosition = Date()
    @State private var visibleLength: TimeInterval = 180 * 86400
    @State private var zoomStart: TrainingProgressWindow?
    @GestureState private var isMagnifying = false

    private var days: [TrainingProgressDay] {
        TrainingProgressDay.grouped(exercise.trainingEntries, period: .all, calendar: calendar)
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
        let visible = visibleDays(points)
        VStack(alignment: .leading, spacing: 16) {
            Picker("Zeitraum", selection: Binding<TrainingProgressPeriod?>(
                get: { period },
                set: { value in
                    if let value { resetWindow(value, points: points) }
                    else { editingCustomRange = true }
                }
            )) {
                ForEach(TrainingProgressPeriod.allCases) { value in
                    Text(value.title).tag(Optional(value))
                }
                Text("Eigener Zeitraum").tag(Optional<TrainingProgressPeriod>.none)
            }
            .pickerStyle(.menu)
            Button { editingCustomRange = true } label: {
                HStack {
                    Text(scrollPosition, format: .dateTime.day().month(.abbreviated).year())
                        + Text(" – ")
                        + Text(window.end.addingTimeInterval(-1),
                               format: .dateTime.day().month(.abbreviated).year())
                    Image(systemName: "calendar")
                }
            }
            .accessibilityLabel("Zeitraum von bis bearbeiten")
            .accessibilityValue("\(scrollPosition.formatted(date: .numeric, time: .omitted)) bis \(window.end.addingTimeInterval(-1).formatted(date: .numeric, time: .omitted))")

            if points.isEmpty {
                Text("Keine Krafttrainings im gewählten Zeitraum.")
                    .foregroundStyle(.secondary)
            } else {
                weightChart(points)
                if let target {
                    LabeledContent("Zielgewicht (gestrichelte Linie)", value: TrainingFormat.weight(target))
                        .font(.caption)
                }
                if let day = selectedDay(in: visible) {
                    dailyDetails(day)
                } else {
                    Text("Keine Krafttrainings im gewählten Zeitraum.")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
        .onAppear {
            guard !hasInitialized else { return }
            hasInitialized = true
            resetWindow(.sixMonths, points: points)
        }
        .sheet(isPresented: $editingCustomRange) {
            TrainingProgressRangeEditor(window: window, calendar: calendar) { value in
                customStart = value.start
                period = nil
                selectedDate = nil
                zoomStart = nil
                applyWindow(value)
            }
        }
        .onChange(of: points.map(\.id)) { _, _ in
            if let period { resetWindow(period, points: points) }
            else {
                applyWindow(window.clamped(to: xDomain(points), minimumLength: min(7 * 86400, visibleLength)))
            }
        }
        .onChange(of: isMagnifying) { _, active in
            if !active { zoomStart = nil }
        }
    }

    private var window: TrainingProgressWindow {
        TrainingProgressWindow(start: scrollPosition, length: visibleLength)
    }

    private func visibleDays(_ points: [TrainingProgressDay]) -> [TrainingProgressDay] {
        points.filter { $0.date >= scrollPosition && $0.date < window.end }
    }

    private func xDomain(_ points: [TrainingProgressDay]) -> ClosedRange<Date> {
        let base = TrainingProgressWindow.domain(firstDay: points.first?.date, now: Date(), calendar: calendar)
        return min(base.lowerBound, customStart ?? base.lowerBound)...base.upperBound
    }

    private func applyWindow(_ value: TrainingProgressWindow) {
        visibleLength = value.length
        scrollPosition = value.start
    }

    private func resetWindow(_ value: TrainingProgressPeriod, points: [TrainingProgressDay]) {
        period = value
        customStart = nil
        selectedDate = nil
        zoomStart = nil
        applyWindow(.preset(value, firstDay: points.first?.date, now: Date(), calendar: calendar))
    }

    private func weightChart(_ points: [TrainingProgressDay]) -> some View {
        let visible = visibleDays(points)
        let selected = selectedDay(in: visible)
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
        .chartScrollableAxes(.horizontal)
        .chartXVisibleDomain(length: visibleLength)
        .chartScrollPosition(x: Binding<Date>(
            get: { scrollPosition },
            set: { value in
                scrollPosition = value
                if let period {
                    let preset = TrainingProgressWindow.preset(period, firstDay: points.first?.date,
                                                               now: Date(), calendar: calendar)
                    if abs(value.timeIntervalSince(preset.start)) > 1 { self.period = nil }
                }
            }
        ))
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
        .chartXSelection(value: Binding<Date?>(
            get: { selectedDate },
            set: { value in
                selectedDate = value.flatMap { TrainingProgressDay.nearest(to: $0, in: visible)?.date }
            }
        ))
        .chartGesture { proxy in
            SpatialTapGesture()
                .onEnded { tap in proxy.selectXValue(at: tap.location.x) }
                .simultaneously(with: zoomGesture(in: xDomain(points)))
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Trainingsverlauf, höchstes Arbeitsgewicht je Tag")
        .accessibilityValue(selected.map {
            "\($0.date.formatted(date: .long, time: .omitted)), \(TrainingFormat.weight($0.weight))"
        } ?? "")
        .accessibilityHint("Nach oben oder unten streichen, um einen anderen Trainingstag auszuwählen.")
        .accessibilityAdjustableAction { direction in
            guard let selected, let index = visible.firstIndex(where: { $0.id == selected.id }) else { return }
            switch direction {
            case .increment: selectedDate = visible[min(index + 1, visible.count - 1)].date
            case .decrement: selectedDate = visible[max(index - 1, 0)].date
            @unknown default: break
            }
        }
    }

    private func zoomGesture(in domain: ClosedRange<Date>) -> some Gesture {
        MagnifyGesture()
            .updating($isMagnifying) { _, active, _ in active = true }
            .onChanged { value in
                period = nil
                if zoomStart == nil { zoomStart = window }
                guard let zoomStart else { return }
                applyWindow(zoomStart.zoomed(by: Double(value.magnification), in: domain))
            }
            .onEnded { _ in zoomStart = nil }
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
