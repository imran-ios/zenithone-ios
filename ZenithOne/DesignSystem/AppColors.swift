//
//  Colors.swift
//  ZenithOne
//
//  Created by Md Imran Ali on 29/12/26.
//

import SwiftUI
import UIKit

extension Color {
    init(hex: UInt) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: 1
        )
    }

    static func adaptive(light: UInt, dark: UInt) -> Color {
        Color(UIColor { trait in
            UIColor(Color(hex: trait.userInterfaceStyle == .dark ? dark : light))
        })
    }

    static let brandPrimary = Color(hex: 0x0B2A4A)
    static let brandAccent = Color(hex: 0x0E9F8A)
    static let appBackground = Color.adaptive(light: 0xF6F8FB, dark: 0x0A0F16)
    static let appSurface = Color.adaptive(light: 0xFFFFFF, dark: 0x121A24)
    static let textPrimary = Color.adaptive(light: 0x10233B, dark: 0xF2F6FB)
    static let textSecondary = Color(hex: 0x64748B)
    static let success = Color(hex: 0x16A34A)
    static let warning = Color(hex: 0xD97706)
    static let error = Color(hex: 0xDC2626)
}
