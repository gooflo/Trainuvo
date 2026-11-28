import Foundation

/// UIKit completion and SwiftUI sheet dismissal may arrive in either order.
/// Consume their combined result once, and ignore callbacks from older attempts.
struct TrainingExportShareState {
    enum Outcome: Equatable {
        case success
        case cancelled
        case failure(String)
    }

    private var sessionID: UUID?
    private var sheetIsClosed = true
    private var outcome: Outcome?

    mutating func begin(id: UUID) {
        sessionID = id
        sheetIsClosed = false
        outcome = nil
    }

    @discardableResult
    mutating func complete(id: UUID, completed: Bool, errorMessage: String?) -> Bool {
        guard sessionID == id, outcome == nil else { return false }
        if let errorMessage { outcome = .failure(errorMessage) }
        else { outcome = completed ? .success : .cancelled }
        return true
    }

    mutating func sheetDidDismiss() {
        sheetIsClosed = true
    }

    mutating func takeResultAfterDismissal() -> Outcome? {
        guard sheetIsClosed, let result = outcome else { return nil }
        outcome = nil
        sessionID = nil
        return result
    }
}
