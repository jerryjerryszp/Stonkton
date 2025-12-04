//
//  AddTradeViewModel.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-24.
//

import Combine
import SwiftData
import SwiftUI

@MainActor
final class AddTradeViewModel: ObservableObject {
    // MARK: Properties

    @Published var ticker: String = ""
    @Published var timeframe: Timeframe = .none
    @Published var direction: Direction = .long
    @Published var entryTime: Date = Date()
    @Published var entryPrice: String = ""
    @Published var exitPrice: String = ""
    @Published var exitType: ExitType = .none
    @Published var result: TradeResult = .breakEven
    @Published var strategy: String = ""
    @Published var notes: String = ""

    private let tradeStore: TradeStoreProtocol

    @Published var isAddingTrade: Bool = false

    // MARK: Initialization

    init(tradeStore: TradeStoreProtocol) {
        self.tradeStore = tradeStore
    }

    convenience init(preview: Bool) {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        /// Used try! simply for previews
        let container = try! ModelContainer(for: Trade.self, configurations: config)
        let tradeStore = TradeStore(modelContext: container.mainContext)
        self.init(tradeStore: tradeStore)
    }

    // MARK: Meat

    var isValid: Bool {
        guard
            ticker.trimmingCharacters(in: .whitespaces).isEmpty.isFalse,
            timeframe.rawValue.isEmpty.isFalse && timeframe != .none,
            entryPrice.isEmpty.isFalse && entryPrice != "$",
            exitPrice.isEmpty.isFalse && exitPrice != "$"
        else { return false }

        return true
    }

    func addTrade() -> Bool {
        isAddingTrade = true
        // using defer here
        // no matter return true or false we are setting the isAddingTrade to false
        defer { isAddingTrade = false }

        let trade = Trade(
            ticker: ticker,
            timeframe: timeframe,
            addedDate: Date(),
            direction: direction,
            entryTime: entryTime,
            entryPrice: entryPrice,
            exitPrice: exitPrice,
            exitType: exitType,
            result: result,
            strategy: strategy,
            notes: notes
        )
        
        do {
            try tradeStore.addTrade(trade)
            return true
        } catch {
            print("add trade failed: \(error.localizedDescription)")
            return false
        }
    }
    
}
