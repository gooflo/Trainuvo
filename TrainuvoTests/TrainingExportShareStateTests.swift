import Foundation
import Testing
@testable import Trainuvo

@MainActor
struct TrainingExportShareStateTests {
    @Test(arguments: [true, false])
    func successWaitsForBothCallbacksAndIsConsumedOnce(completionFirst: Bool) {
        var state = TrainingExportShareState()
        let id = UUID()
        state.begin(id: id)
        if completionFirst { state.complete(id: id, completed: true, errorMessage: nil) }
        else { state.sheetDidDismiss() }
        #expect(state.takeResultAfterDismissal() == nil)
        if completionFirst { state.sheetDidDismiss() }
        else { state.complete(id: id, completed: true, errorMessage: nil) }
        #expect(state.takeResultAfterDismissal() == .success)
        #expect(state.takeResultAfterDismissal() == nil)
        #expect(!state.complete(id: id, completed: true, errorMessage: nil))
    }

    @Test func cancellationNeverBecomesSuccessAndAnotherAttemptCanSucceed() {
        var state = TrainingExportShareState()
        let cancelled = UUID()
        state.begin(id: cancelled)
        state.sheetDidDismiss()
        #expect(state.takeResultAfterDismissal() == nil)
        state.complete(id: cancelled, completed: false, errorMessage: nil)
        #expect(state.takeResultAfterDismissal() == .cancelled)
        let next = UUID()
        state.begin(id: next)
        state.complete(id: next, completed: true, errorMessage: nil)
        state.sheetDidDismiss()
        #expect(state.takeResultAfterDismissal() == .success)
    }

    @Test(arguments: [true, false])
    func errorPreventsSuccessRegardlessOfCompletedFlag(completed: Bool) {
        var state = TrainingExportShareState()
        let id = UUID()
        state.begin(id: id)
        state.complete(id: id, completed: completed, errorMessage: "Speichern fehlgeschlagen")
        state.sheetDidDismiss()
        #expect(state.takeResultAfterDismissal() == .failure("Speichern fehlgeschlagen"))
    }

    @Test func lateAndDuplicateCompletionsCannotCloseANewerAttempt() {
        var state = TrainingExportShareState()
        let old = UUID()
        state.begin(id: old)
        state.sheetDidDismiss()
        let current = UUID()
        state.begin(id: current)
        #expect(!state.complete(id: old, completed: true, errorMessage: nil))
        state.sheetDidDismiss()
        #expect(state.takeResultAfterDismissal() == nil)
        #expect(state.complete(id: current, completed: false, errorMessage: nil))
        #expect(!state.complete(id: current, completed: true, errorMessage: nil))
        #expect(state.takeResultAfterDismissal() == .cancelled)
    }
}
