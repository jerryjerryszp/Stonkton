//
//  TradeStore.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-22.
//

import SwiftUI
import SwiftData
import Combine

@MainActor
protocol TradeStoreProtocol {
    // Trades
    func fetchTrades() throws -> [Trade]
    func addTrade(_ trade: Trade) throws
    func deleteTrade(_ trade: Trade) throws

    // Strategies
    func fetchStrategies() throws -> [Strategy]
    func addStrategy(_ strategy: Strategy) throws
    func deleteStrategy(_ strategy: Strategy) throws
}

@MainActor
final class TradeStore: TradeStoreProtocol {
    // MARK: - Properties

    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // MARK: - Trades

    func fetchTrades() throws -> [Trade] {
        let descriptor = FetchDescriptor<Trade>(sortBy: [SortDescriptor(\Trade.addedDate, order: .reverse)])
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    /*
    // if I want to use predicate to sort out before fetching
    func fetchTrades(
        sortedByNewest: Bool = true,
        filterTicker: String? = nil
    ) throws -> [Trade] {
        var sort: SortDescriptor<Trade>
        
        if sortedByNewest {
            sort = SortDescriptor(\Trade.addedDate, order: .reverse)
        } else {
            sort = SortDescriptor(\Trade.addedDate, order: .forward)
        }
        
        if let ticker = filterTicker,
            !ticker.trimmingCharacters(in: .whitespaces).isEmpty {
            let predicate = #Predicate<Trade> { trade in
                trade.ticker.localizedStandardContains(ticker)
            }
            
            let descriptor = FetchDescriptor<Trade>(predicate: predicate, sortBy: [sort])
            
            return try modelContext.fetch(descriptor)
        } else {
            let descriptor = FetchDescriptor<Trade>(sortBy: [sort])
            return try modelContext.fetch(descriptor)
        }
    }
     */
    
    func addTrade(_ trade: Trade) throws {
        modelContext.insert(trade)
        try modelContext.save()
    }

    func updateTrade(_ trade: Trade) throws {
        // Trade is a reference-type model in SwiftData; modify and save
        try modelContext.save()
    }

    func deleteTrade(_ trade: Trade) throws {
        modelContext.delete(trade)
        try modelContext.save()
    }

    // MARK: - Strategies

    func fetchStrategies() throws -> [Strategy] {
        let descriptor = FetchDescriptor<Strategy>(sortBy: [SortDescriptor(\.name)])
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    func addStrategy(_ strategy: Strategy) throws {
        modelContext.insert(strategy)
        try modelContext.save()
    }

    func deleteStrategy(_ strategy: Strategy) throws {
        modelContext.delete(strategy)
        try modelContext.save()
    }
}
