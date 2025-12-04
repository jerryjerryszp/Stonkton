//
//  TickerSearchView.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-27.
//

import SwiftUI
import SwiftData
import Combine

struct TickerSearchView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: TickerSearchViewModel

    let onSelect: (FMPTicker) -> Void

    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()

            VStack(spacing: 16) {
                // Search Bar
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(Color.textSecondary)

                    TextField("Search here...", text: $viewModel.searchText)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .onChange(of: viewModel.searchText) { _, newValue in
                            viewModel.onSearchTextChanged()
                        }
                }
                .background(Color.backgroundPrimary)
                .cornerRadius(12)
                .padding(.horizontal, 16)
                .padding(.top, 16)

                // Scrollable Results
                ScrollView {
                    LazyVStack(spacing: 12) {
                        if viewModel.searchText.isEmpty {
                            EmptySearchView(
                                title: "Search for a ticker",
                                message: "Start typing a ticker symbol (e.g. 'AAPL') to begin searching."
                            )
                        } else if viewModel.results.isEmpty {
                            EmptySearchView(
                                title: "No results",
                                message: "We couldn't find any tickers for the symbol you provided."
                            )
                        } else {
                            ForEach(viewModel.results) { ticker in
                                Button {
                                    onSelect(ticker)
                                    dismiss()
                                } label: {
                                    VStack(alignment: .leading) {
                                        Text(ticker.symbol)
                                            .font(.body.weight(.semibold))
                                            .foregroundStyle(Color.textPrimary)
                                        Text(ticker.name)
                                            .font(.caption2)
                                            .foregroundStyle(Color.textSecondary)
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                                    .background(Color.backgroundPrimary)
                                    .cornerRadius(12)
                                }
                                .buttonStyle(.plain)
                            }
                        }

                        if viewModel.isLoading {
                            ProgressView().padding()
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
        }
        .navigationTitle("Search Ticker")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
        .background(Color.backgroundPrimary)
    }
}
