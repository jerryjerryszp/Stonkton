//
//  TradeListView.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-22.
//

import SwiftUI
import SwiftData
import Combine

struct TradeListView: View {
    @Environment(\.modelContext) private var modelContext
    @StateObject private var viewModel: TradeListViewModel

    @State private var showAdd = false
    
    init(viewModel: TradeListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundPrimary.ignoresSafeArea()

                VStack {
                    // Summary Card
                    SummaryCardView(
                        totalCount: viewModel.totalTrades,
                        longCount: viewModel.longCount,
                        shortCount: viewModel.shortCount,
                        totalWinRate: viewModel.totalWinRate,
                        longWinRate: viewModel.longWinRate,
                        shortWinRate: viewModel.shortWinRate,
                        slices: viewModel.slices
                    )

                    // Filter
                    RoundedTextField("Filter by ticker", text: $viewModel.filterTicker)
                        .padding(.horizontal, 16)

                    // List of trades
                    ZStack {
                        List {
                            ForEach(viewModel.filteredTrades) { trade in
                                TradeCell(trade: trade)
                                    .listRowInsets(EdgeInsets())
                                    .background(Color.backgroundCard)
                            }
                            .onDelete { indexSet in
                                indexSet.forEach { index in
                                    let trade = viewModel.filteredTrades[index]
                                    viewModel.deleteTrade(trade)
                                }
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                        .background(Color.backgroundCard)
                        .scrollDismissesKeyboard(.immediately)

                        if viewModel.totalTrades == 0 {
                            VStack(alignment: .center, spacing: 8) {
                                Text("Trade List is empty")
                                    .font(.subheadline).fontWeight(.semibold)
                                    .foregroundStyle(Color.textPrimary)
                                Text("When trades are added they will appear here.")
                                    .font(.caption)
                                    .foregroundStyle(Color.textPrimary)
                                Spacer()
                            }
                            .padding(.top, 100)
                        }
                    }
                }
                .navigationTitle("Trade Tracker")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button { showAdd = true } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "plus")
                                    .font(.caption).fontWeight(.semibold)
                                Text("Add Trade")
                                    .font(.subheadline).fontWeight(.semibold)
                            }
                        }
                    }
                }
                .sheet(isPresented: $showAdd) {
                    // add trade view
                    AddTradeView(tradeStore: TradeStore(modelContext: modelContext)) {
                        viewModel.loadTrades()
                    }
                }
                .onAppear {
                    viewModel.loadTrades()
                }
            }
        }
    }
}
