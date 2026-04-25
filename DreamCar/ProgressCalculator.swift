import Foundation

/// Pure progress math for a single car goal. Pass total savings (`initialSavings` + sum of entries).
enum ProgressCalculator {
    static func progress(totalSavings: Double, carPrice: Double) -> Double {
        guard carPrice > 0 else { return 0 }
        return min(max(totalSavings / carPrice, 0), 1)
    }

    static func remaining(carPrice: Double, totalSavings: Double) -> Double {
        max(0, carPrice - totalSavings)
    }

    static func visualDistance(maxDistanceMeters: Double, progress: Double) -> Double {
        let clamped = min(max(progress, 0), 1)
        return maxDistanceMeters * (1 - clamped)
    }

    /// Whole months to reach the goal at a constant monthly rate, or `nil` if rate is missing or non-positive.
    static func estimatedMonthsRemaining(remainingAmount: Double, monthlySaving: Double?) -> Int? {
        guard let monthly = monthlySaving, monthly > 0, remainingAmount > 0 else { return nil }
        return Int(ceil(remainingAmount / monthly))
    }
}
