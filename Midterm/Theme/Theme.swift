//
//  Theme.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex.trimmingCharacters(in: CharacterSet(charactersIn: "#")))
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        let r = Double((rgb & 0xFF0000) >> 16) / 255
        let g = Double((rgb & 0x00FF00) >> 8) / 255
        let b = Double(rgb & 0x0000FF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

enum AppTheme {
    static let background      = Color(hex: "1C1B29")
    static let card            = Color(hex: "2A2940")
    static let accentPurple    = Color(hex: "6C63FF")
    static let accentOrange    = Color(hex: "FFA53C")
    static let accentBlue      = Color(hex: "4A90E2")
    static let accentRed       = Color(hex: "FF5C5C")
    static let accentGreen     = Color(hex: "3DDC97")
    static let textPrimary     = Color.white
    static let textSecondary   = Color.white.opacity(0.6)
    static let cardCorner: CGFloat = 18
    static let screenPadding: CGFloat = 20
}

struct CardBackground: ViewModifier {
    func body(content: Content) -> some View {
        content.padding(16).background(AppTheme.card).cornerRadius(AppTheme.cardCorner)
    }
}
extension View { func cardStyle() -> some View { modifier(CardBackground()) } }

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 17, weight: .semibold))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(AppTheme.accentPurple.opacity(configuration.isPressed ? 0.7 : 1))
            .cornerRadius(14)
    }
}

