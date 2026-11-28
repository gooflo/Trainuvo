import XCTest

final class TrainingImportLayoutUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testImportActionRemainsVisibleAndCancelCanReopenDialog() {
        XCUIDevice.shared.orientation = .portrait
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(de)", "-AppleLocale", "de_DE"]
        app.launch()
        defer { app.terminate() }

        let settings = app.buttons["Einstellungen"].firstMatch
        XCTAssertTrue(settings.waitForExistence(timeout: 10))
        settings.tap()

        let identified = app.buttons["trainingCSVImportEntry"].firstMatch
        let entry = identified.waitForExistence(timeout: 3)
            ? identified : app.buttons["Krafttrainings importieren (CSV)"].firstMatch
        guard entry.exists else {
            XCTFail("CSV-Import-Einstieg nicht gefunden. UI-Testüberarbeitung siehe t57.")
            return
        }
        // Keep the normal-size check short; no repeated scrolling or polling.
        if !entry.isHittable { app.swipeUp() }
        guard entry.isHittable else {
            XCTFail("CSV-Import-Einstieg nicht antippbar. UI-Testüberarbeitung siehe t57.")
            return
        }

        // No file selection or data changes: check first and repeated presentation.
        for _ in 0..<2 {
            entry.tap()
            let action = app.buttons["trainingCSVImportAction"]
            XCTAssertTrue(action.waitForExistence(timeout: 5))
            XCTAssertFalse(action.isEnabled)
            XCTAssertGreaterThan(action.frame.height, 0)
            let center = CGPoint(x: action.frame.midX, y: action.frame.midY)
            XCTAssertTrue(app.windows.firstMatch.frame.contains(center))

            app.swipeUp()
            XCTAssertTrue(app.windows.firstMatch.frame.contains(
                CGPoint(x: action.frame.midX, y: action.frame.midY)
            ))
            let cancel = app.buttons["trainingCSVImportCancel"]
            XCTAssertTrue(cancel.isHittable)
            cancel.tap()
            XCTAssertTrue(entry.waitForExistence(timeout: 3))
        }
    }
}
