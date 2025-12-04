//
//  ColorTokens.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-25.
//

import SwiftUI

// MARK: - Color Tokens
extension Color {
    // Light mode tokens
//    static let backgroundPrimaryLight = Color("backgroundPrimaryLight") // cream background
//    static let cardLight = Color("cardLight") // white / off-white cards
//    static let primaryLight = Color("primaryLight") // primary blue
//    static let textPrimaryLight = Color("textPrimaryLight")
//
//    // Dark mode tokens
//    static let backgroundPrimaryDark = Color("backgroundPrimaryDark") // dark gray
//    static let cardDark = Color("cardDark")
//    static let primaryDark = Color("primaryDark")
//    static let textPrimaryDark = Color("textPrimaryDark")

    // Semantic helpers
    static var backgroundPrimary: Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color.backgroundPrimaryDark) : UIColor(Color.backgroundPrimaryLight)
        })
    }

    static var backgroundCard: Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color.backgroundCardDark) : UIColor(Color.backgroundCardLight)
        })
    }

    static var buttonPrimaryEnabled: Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color.buttonPrimaryEnabledDark) : UIColor(Color.buttonPrimaryEnabledLight)
        })
    }

    static var buttonPrimaryDisabled: Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color.buttonPrimaryDisabledDark) : UIColor(Color.buttonPrimaryDisabledLight)
        })
    }

    static var textPrimary: Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color.textPrimaryDark) : UIColor(Color.textPrimaryLight)
        })
    }

    static var textSecondary: Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color.textSecondaryDark) : UIColor(Color.textSecondaryLight)
        })
    }

    static var badgeWin: Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color.green) : UIColor(Color.badgeWinLight)
        })
    }

    static var badgeLoss: Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(Color.red) : UIColor(Color.badgeLossLight)
        })
    }
}
