//
//  DesignSystem.swift
//  Poker Trainer
//

import SwiftUI

// MARK: - Color Extensions
extension Color {
    // Helper for hex colors
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6: // RGB
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }

    // Background
    static let appBackground = Color(hex: "0A0E27")

    // Primary Actions
    static let appPrimary = Color(hex: "00F0FF")

    // Feedback States
    static let appSuccess = Color(hex: "39FF14")
    static let appError = Color(hex: "FF006E")

    // Text
    static let appTextPrimary = Color.white
    static let appTextSecondary = Color(hex: "8B92A8")
}

// MARK: - Typography
enum AppFontSize {
    static let body: CGFloat = 14
    static let header: CGFloat = 20
    static let content: CGFloat = 32
}

// MARK: - Spacing
enum AppSpacing {
    static let xs: CGFloat = 8
    static let sm: CGFloat = 16
    static let md: CGFloat = 24
    static let lg: CGFloat = 32
    static let xl: CGFloat = 48
}
