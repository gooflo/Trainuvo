import XCTest

final class TrainingImportLayoutUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testImportActionRemainsVisibleAndCancelCanReopenDialog() {
        checkImportLayout()
    }

    @MainActor
    func testImportActionRemainsVisibleWithAccessibilityTextSize() {
        checkImportLayout(contentSize: "UICTContentSizeCategoryAccessibilityXXXL")
    }

    @MainActor
    private func checkImportLayout(contentSize: String? = nil) {
        XCUIDevice.shared.orientation = .portrait
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(de)", "-AppleLocale", "de_DE"]
        if let contentSize {
            app.launchArguments += ["-UIPreferredContentSizeCategoryName", contentSize]
        }
        app.launch()
        defer { app.terminate() }

        let settings = app.buttons["Einstellungen"].firstMatch
        XCTAssertTrue(settings.waitForExistence(timeout: 10))
        settings.tap()

        guard var entry = revealImportEntry(in: app) else { return }

        // No file selection or data changes: test both the first and repeated presentation.
        for _ in 0..<2 {
            entry.tap()
            let action = app.buttons["trainingCSVImportAction"]
            XCTAssertTrue(action.waitForExistence(timeout: 5))
            XCTAssertFalse(action.isEnabled) // Empty preview must never permit a save.
            XCTAssertGreaterThan(action.frame.height, 0)
            let center = CGPoint(x: action.frame.midX, y: action.frame.midY)
            XCTAssertTrue(app.windows.firstMatch.frame.contains(center))

            // Scrolling the long format information must not scroll the action off screen.
            app.swipeUp()
            XCTAssertTrue(app.windows.firstMatch.frame.contains(
                CGPoint(x: action.frame.midX, y: action.frame.midY)
            ))
            let cancel = app.buttons["trainingCSVImportCancel"]
            XCTAssertTrue(cancel.isHittable)
            cancel.tap()
            guard let reopened = revealImportEntry(in: app) else { return }
            entry = reopened
        }
    }

    @MainActor
    private func revealImportEntry(in app: XCUIApplication) -> XCUIElement? {
        let form = app.descendants(matching: .any).matching(identifier: "settingsForm").firstMatch
        var trace: [String] = []
        guard form.waitForExistence(timeout: 10) else {
            recordImportFailure("Einstellungsliste nicht gefunden.", app: app, form: form, trace: trace)
            return nil
        }

        // Small drags stay inside the settings sheet instead of swiping the whole app.
        for attempt in 0...12 {
            let entry = importEntry(in: form)
            let viewport = settingsViewport(form: form, app: app)
            guard !viewport.isEmpty, !viewport.isNull else { break }
            let reachable = XCTNSPredicateExpectation(
                predicate: NSPredicate { _, _ in
                    entry.exists && entry.isHittable && entry.frame.width > 0 && entry.frame.height > 0
                        && viewport.insetBy(dx: -1, dy: -1).contains(entry.frame)
                },
                object: entry
            )
            if XCTWaiter.wait(for: [reachable], timeout: 1) == .completed { return entry }
            let exists = entry.exists
            let hittable = exists && entry.isHittable
            let frame = exists ? entry.frame : .zero
            let dragDown = !frame.isEmpty && frame.minY < viewport.minY
            trace.append("Schritt \(attempt): exists=\(exists), hittable=\(hittable), frame=\(frame), viewport=\(viewport), Richtung=\(dragDown ? "abwärts" : "aufwärts")")
            guard attempt < 12 else { break }
            let distance = min(120, viewport.height * 0.22)
            let window = app.windows.firstMatch
            let origin = window.coordinate(withNormalizedOffset: .zero)
            let startY = viewport.minY + viewport.height * (dragDown ? 0.35 : 0.65)
            let endY = startY + (dragDown ? distance : -distance)
            let start = origin.withOffset(CGVector(dx: viewport.midX - window.frame.minX,
                                                   dy: startY - window.frame.minY))
            let end = origin.withOffset(CGVector(dx: viewport.midX - window.frame.minX,
                                                 dy: endY - window.frame.minY))
            start.press(forDuration: 0.05, thenDragTo: end)
        }
        recordImportFailure("CSV-Import-Einstieg nach gezieltem Scrollen nicht vollständig sichtbar und antippbar.",
                            app: app, form: form, trace: trace)
        return nil
    }

    @MainActor
    private func importEntry(in form: XCUIElement) -> XCUIElement {
        let identified = form.buttons["trainingCSVImportEntry"].firstMatch
        if identified.exists { return identified }
        // SwiftUI may expose the row label separately from its button identifier.
        let labelled = form.buttons["Krafttrainings importieren (CSV)"].firstMatch
        if labelled.exists { return labelled }
        return form.descendants(matching: .any).matching(identifier: "trainingCSVImportEntry").firstMatch
    }

    @MainActor
    private func settingsViewport(form: XCUIElement, app: XCUIApplication) -> CGRect {
        let visible = form.frame.intersection(app.windows.firstMatch.frame)
        guard !visible.isNull, !visible.isEmpty else { return .zero }
        let navigation = app.navigationBars["Einstellungen"].firstMatch
        let top = navigation.exists ? max(visible.minY, navigation.frame.maxY) : visible.minY
        return CGRect(x: visible.minX, y: top, width: visible.width, height: max(0, visible.maxY - top))
    }

    @MainActor
    private func recordImportFailure(_ message: String, app: XCUIApplication,
                                     form: XCUIElement, trace: [String]) {
        let screenshot = XCTAttachment(screenshot: app.screenshot())
        screenshot.name = "CSV-Import – Bildschirm bei Suchfehler"
        screenshot.lifetime = .keepAlways
        add(screenshot)
        let details = XCTAttachment(string: trace.joined(separator: "\n")
            + "\nEinstellungsliste:\n" + (form.exists ? form.debugDescription : "nicht gefunden")
            + "\nButtons:\n" + app.buttons.debugDescription)
        details.name = "CSV-Import – Scrollschritte und Accessibility-Elemente"
        details.lifetime = .keepAlways
        add(details)
        XCTFail(message)
    }
}
