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
        let waitingResult = state.takeResultAfterDismissal()
        #expect(waitingResult == nil)
        if completionFirst { state.sheetDidDismiss() }
        else { state.complete(id: id, completed: true, errorMessage: nil) }
        let completedResult = state.takeResultAfterDismissal()
        #expect(completedResult == .success)
        let repeatedResult = state.takeResultAfterDismissal()
        #expect(repeatedResult == nil)
        let acceptedDuplicate = state.complete(id: id, completed: true, errorMessage: nil)
        #expect(!acceptedDuplicate)
    }

    @Test func cancellationNeverBecomesSuccessAndAnotherAttemptCanSucceed() {
        var state = TrainingExportShareState()
        let cancelled = UUID()
        state.begin(id: cancelled)
        state.sheetDidDismiss()
        let waitingResult = state.takeResultAfterDismissal()
        #expect(waitingResult == nil)
        state.complete(id: cancelled, completed: false, errorMessage: nil)
        let cancelledResult = state.takeResultAfterDismissal()
        #expect(cancelledResult == .cancelled)
        let next = UUID()
        state.begin(id: next)
        state.complete(id: next, completed: true, errorMessage: nil)
        state.sheetDidDismiss()
        let nextResult = state.takeResultAfterDismissal()
        #expect(nextResult == .success)
    }

    @Test(arguments: [true, false])
    func errorPreventsSuccessRegardlessOfCompletedFlag(completed: Bool) {
        var state = TrainingExportShareState()
        let id = UUID()
        state.begin(id: id)
        state.complete(id: id, completed: completed, errorMessage: "Speichern fehlgeschlagen")
        state.sheetDidDismiss()
        let failedResult = state.takeResultAfterDismissal()
        #expect(failedResult == .failure("Speichern fehlgeschlagen"))
    }

    @Test func lateAndDuplicateCompletionsCannotCloseANewerAttempt() {
        var state = TrainingExportShareState()
        let old = UUID()
        state.begin(id: old)
        state.sheetDidDismiss()
        let current = UUID()
        state.begin(id: current)
        let acceptedOld = state.complete(id: old, completed: true, errorMessage: nil)
        #expect(!acceptedOld)
        state.sheetDidDismiss()
        let waitingResult = state.takeResultAfterDismissal()
        #expect(waitingResult == nil)
        let acceptedCurrent = state.complete(id: current, completed: false, errorMessage: nil)
        #expect(acceptedCurrent)
        let acceptedDuplicate = state.complete(id: current, completed: true, errorMessage: nil)
        #expect(!acceptedDuplicate)
        let cancelledResult = state.takeResultAfterDismissal()
        #expect(cancelledResult == .cancelled)
    }
}
