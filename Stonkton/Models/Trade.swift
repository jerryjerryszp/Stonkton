//
//  Trade.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-22.
//

import SwiftUI
import SwiftData

@Model
final class Trade: Identifiable {
    @Attribute(.unique) var id: UUID
    var ticker: String
    var timeframe: Timeframe
    var addedDate: Date
    var direction: Direction
    var entryTime: Date
    var entryPrice: String
    var exitPrice: String
    var exitType: ExitType
    var result: TradeResult
    var strategy: String
    var notes: String

    init(
        id: UUID = UUID(),
        ticker: String,
        timeframe: Timeframe,
        addedDate: Date,
        direction: Direction,
        entryTime: Date,
        entryPrice: String,
        exitPrice: String,
        exitType: ExitType,
        result: TradeResult,
        strategy: String,
        notes: String
    ) {
        self.id = id
        self.ticker = ticker
        self.timeframe = timeframe
        self.addedDate = addedDate
        self.direction = direction
        self.entryTime = entryTime
        self.entryPrice = entryPrice
        self.exitPrice = exitPrice
        self.exitType = exitType
        self.result = result
        self.strategy = strategy
        self.notes = notes
    }
}
