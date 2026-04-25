import Foundation

struct GamificationProfile {
    var xp: Int
    var level: Int
    var streakDays: Int
    var badges: [String]

    mutating func addXP(_ amount: Int) {
        xp += amount
        level = max(1, (xp / 250) + 1)
    }
}
