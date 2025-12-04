//
//  TradeInfoTypes.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-25.
//

import SwiftUI

enum Timeframe: String, CaseIterable, Identifiable, Codable {
    case oneMinute = "1m"
    case fiveMinutes = "5m"
    case fifteenMinutes = "15m"
    case thirtyMinutes = "30m"
    case oneHour = "1h"
    case twoHours = "2h"
    case fourHours = "4h"
    case oneDay = "1D"
    case oneWeek = "1W"
    case oneMonth = "1M"
    case none = "none"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .oneMinute: "1 min"
        case .fiveMinutes: "5 min"
        case .fifteenMinutes: "15 min"
        case .thirtyMinutes: "30 min"
        case .oneHour: "1 hr"
        case .twoHours: "2 hr"
        case .fourHours: "4 hr"
        case .oneDay: "1 Day"
        case .oneWeek: "1 Week"
        case .oneMonth: "1 Month"
        case .none: "None"
        }
    }
}

enum Direction: String, Codable, CaseIterable {
    case long = "Long"
    case short = "Short"
}

enum TradeResult: String, Codable, CaseIterable {
    case win = "Win"
    case loss = "Loss"
    case breakEven = "Break Even"

    var badgeColor: Color {
        switch self {
        case .win: Color.badgeWin
        case .loss: Color.badgeLoss
        case .breakEven: Color.gray
        }
    }
}

enum ExitType: String, Codable, CaseIterable, Identifiable {
    var id: String { rawValue }

    case none = "None"
    case manuallyTriggeredTakeProfit = "Manually triggered take profit"
    case manuallyTriggeredStopLoss = "Manually triggered stop loss"
    case autoTriggeredTakeProfit = "Auto triggered take profit"
    case autoTriggeredStopLoss = "Auto triggered stop loss"
}
