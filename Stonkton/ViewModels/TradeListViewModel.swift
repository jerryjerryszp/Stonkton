//
//  TradeListViewModel.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-22.
//

import Combine
import SwiftData
import SwiftUI

@MainActor
final class TradeListViewModel: ObservableObject {
    @Published var trades: [Trade] = []
    @Published var filterTicker: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    private let tradeStore: TradeStoreProtocol
    private let modelContext: ModelContext

    init(tradeStore: TradeStoreProtocol, modelContext: ModelContext) {
        self.tradeStore = tradeStore
        self.modelContext = modelContext

        loadTrades()
    }

    var filteredTrades: [Trade] {
        if filterTicker.isEmpty {
            return trades
        }
        
        return trades.filter { $0.ticker.lowercased().contains(filterTicker.lowercased()) }
    }

    var totalTrades: Int {
        trades.count
    }

    var longCount: Int {
        trades.filter { $0.direction == .long }.count
    }

    var shortCount: Int {
        trades.filter { $0.direction == .short }.count
    }

    var totalWinRate: String {
        let winRate = calculateWinRate(with: trades)
        return String(format: "%.1f", winRate) + "%"
    }

    var longWinRate: String {
        guard trades.isEmpty.isFalse else { return "0.0%" }
        let longTrades = trades.filter { $0.direction == .long }
        let winRate = calculateWinRate(with: longTrades)

        return String(format: "%.1f", winRate) + "%"
    }

    var shortWinRate: String {
        guard trades.isEmpty.isFalse else { return "0.0%" }
        let longTrades = trades.filter { $0.direction == .short }
        let winRate = calculateWinRate(with: longTrades)

        return String(format: "%.1f", winRate) + "%"
    }

    var slices: [ChartSlice] {
        [
            ChartSlice(label: "Win", value: totalWinCount, color: Color.badgeWin),
            ChartSlice(label: "Break-even", value: totalBreakEvenCount, color: .gray.opacity(0.44)),
            ChartSlice(label: "Loss", value: totalLossCount, color: Color.badgeLoss),
        ].filter { $0.value > 0 }
    }

    // MARK: - TradeStore methods

    func loadTrades() {
        isLoading = true
        errorMessage = nil

        do {
            let results = try tradeStore.fetchTrades()
//            let results = try tradeStore.fetchTrades(sortedByNewest: true, filterTicker: filterTicker)

            DispatchQueue.main.async {
                self.trades = results
                self.isLoading = false
            }
        } catch {
            DispatchQueue.main.async {
                self.errorMessage = "Failed to load trades: \(error.localizedDescription)"
                self.isLoading = false
            }
        }
    }

    func deleteTrade(_ trade: Trade) {
        do {
            try tradeStore.deleteTrade(trade)
            loadTrades()
        } catch {
            print("Delete failed: \(error.localizedDescription)")
        }
    }
    
    func clearFilter() {
        filterTicker = ""
        loadTrades()
    }
    
    func refresh() {
        loadTrades()
    }

    // MARK: - Helpers

    private func calculateWinRate(with trades: [Trade]) -> Double {
        guard trades.isEmpty.isFalse else { return 0 }

        let tradeCount = Double(trades.count)
        let winCount = Double(trades.filter({ $0.result == .win }).count)
        let winRate = (winCount / tradeCount) * 100

        return winRate
    }

    private var totalWinCount: Int {
        trades.filter { $0.result == .win }.count
    }

    private var totalLossCount: Int {
        trades.filter { $0.result == .loss }.count
    }

    private var totalBreakEvenCount: Int {
        trades.filter { $0.result == .breakEven }.count
    }
}
