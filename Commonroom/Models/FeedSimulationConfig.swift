import Foundation
import Observation

enum FeedFailureMode: String, CaseIterable, Identifiable, Sendable {
    case none = "None"
    case failNextPagination = "Fail Next Page"
    case failEveryPagination = "Fail Every Page"
    case failRefresh = "Fail Refresh"
    case failInitialLoad = "Fail Initial Load"

    var id: String { rawValue }

    var summary: String {
        switch self {
        case .none:
            return "Requests succeed normally."
        case .failNextPagination:
            return "The very next pagination request throws an error, then resets to None."
        case .failEveryPagination:
            return "Every pagination request throws a simulated timeout error."
        case .failRefresh:
            return "Pull-to-refresh requests throw a simulated server error."
        case .failInitialLoad:
            return "Initial feed requests throw a simulated connection error."
        }
    }
}

enum FeedSimulationPreset: String, CaseIterable, Identifiable, Sendable {
    case realistic = "Default (Subtle Overlap)"
    case duplicatePages = "Repro: Duplicate Posts"
    case overlappingRequests = "Repro: Refresh / Page Race"
    case paginationFailure = "Repro: Pagination Failure"

    var id: String { rawValue }

    var description: String {
        switch self {
        case .realistic:
            return "Short realistic delays with subtle page boundary overlap enabled."
        case .duplicatePages:
            return "Page 2 & 3 overlap with 2 items from the previous page boundary."
        case .overlappingRequests:
            return "Slow refresh (2.5s) and fast pagination (0.35s) to expose overlapping request races."
        case .paginationFailure:
            return "Triggers an error on the next pagination request so you can observe lost feed state and retry behavior."
        }
    }
}

@Observable
final class FeedSimulationSettings {
    var initialDelaySeconds: Double = 0.35
    var refreshDelaySeconds: Double = 0.45
    var paginationDelaySeconds: Double = 0.60
    var overlappingPageDataEnabled: Bool = true
    var overlapItemCount: Int = 2
    var failureMode: FeedFailureMode = .none

    var hasActiveWarning: Bool {
        failureMode != .none || refreshDelaySeconds > 1.2 || paginationDelaySeconds > 1.2 || overlappingPageDataEnabled
    }

    var activeSummaryLabel: String? {
        if failureMode != .none {
            return "Sim: \(failureMode.rawValue)"
        }
        if refreshDelaySeconds >= 1.5 || paginationDelaySeconds >= 1.5 {
            return String(format: "Sim: Refresh %.1fs / Page %.1fs", refreshDelaySeconds, paginationDelaySeconds)
        }
        if overlappingPageDataEnabled {
            return "Sim: Overlapping Pages (\(overlapItemCount))"
        }
        return nil
    }

    func applyPreset(_ preset: FeedSimulationPreset) {
        switch preset {
        case .realistic:
            initialDelaySeconds = 0.35
            refreshDelaySeconds = 0.45
            paginationDelaySeconds = 0.60
            overlappingPageDataEnabled = true
            overlapItemCount = 2
            failureMode = .none
        case .duplicatePages:
            initialDelaySeconds = 0.25
            refreshDelaySeconds = 0.35
            paginationDelaySeconds = 0.35
            overlappingPageDataEnabled = true
            overlapItemCount = 2
            failureMode = .none
        case .overlappingRequests:
            initialDelaySeconds = 0.25
            refreshDelaySeconds = 2.50
            paginationDelaySeconds = 0.35
            overlappingPageDataEnabled = false
            overlapItemCount = 2
            failureMode = .none
        case .paginationFailure:
            initialDelaySeconds = 0.25
            refreshDelaySeconds = 0.40
            paginationDelaySeconds = 0.45
            overlappingPageDataEnabled = false
            overlapItemCount = 2
            failureMode = .failNextPagination
        }
    }
}
