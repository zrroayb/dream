import SwiftUI

enum AppTheme {
    static let primary = Color(red: 79/255, green: 70/255, blue: 229/255)
    static let secondary = Color(red: 6/255, green: 182/255, blue: 212/255)
    static let success = Color(red: 34/255, green: 197/255, blue: 94/255)
    static let warning = Color(red: 245/255, green: 158/255, blue: 11/255)
    static let danger = Color(red: 239/255, green: 68/255, blue: 68/255)
    static let lightBackground = Color(red: 248/255, green: 250/255, blue: 252/255)
    static let darkBackground = Color(red: 11/255, green: 18/255, blue: 32/255)

    static let heroGradient = LinearGradient(
        colors: [primary, secondary],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
