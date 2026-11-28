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

        let entry = app.buttons["trainingCSVImportEntry"]
        guard revealImportEntry(entry, in: app) else {
            XCTFail("CSV-Import-Einstieg nach sechs Scrollversuchen nicht erreichbar.")
            return
        }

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
            guard revealImportEntry(entry, in: app) else {
                XCTFail("CSV-Import-Einstieg nach Abbrechen nicht erneut erreichbar.")
                return
            }
        }
    }

    @MainActor
    private func revealImportEntry(_ entry: XCUIElement, in app: XCUIApplication) -> Bool {
        // Form rows can be absent from the accessibility tree until scrolled into view.
        // Wait for transitions after each swipe, without requiring existence beforehand.
        for attempt in 0...6 {
            let reachable = XCTNSPredicateExpectation(
                predicate: NSPredicate { _, _ in entry.exists && entry.isHittable },
                object: entry
            )
            if XCTWaiter.wait(for: [reachable], timeout: 1) == .completed { return true }
            if attempt < 6 { app.swipeUp() }
        }
        return false
    }
}
