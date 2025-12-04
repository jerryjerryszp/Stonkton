//
//  AddTradeView.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-24.
//

import SwiftUI
import SwiftData
import Combine

struct AddTradeView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var viewModel: AddTradeViewModel

    @State private var showTickerSearch = false
    @State private var isLong: Bool = true

    @FocusState private var focusedField: FocusedField?

    var onTradeAdded: (() -> Void)?

    enum FocusedField {
        case entryPrice
        case exitPrice
        case strategy
        case notes
    }

    init(tradeStore: TradeStore, onTradeAdded: (() -> Void)? = nil) {
        self.viewModel = AddTradeViewModel(tradeStore: tradeStore)
        self.onTradeAdded = onTradeAdded
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Color.backgroundPrimary.ignoresSafeArea()

                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 16) {
                            // Intro header
                            header

                            // Basic info card
                            basicInfoCard

                            // Strategy Notes Card
                            strategyNotesCard

                            // Extra Info
                            extraInfoStack
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 16)
                        .padding(.bottom, 120)
                    }
                    .scrollDismissesKeyboard(.immediately)
                    .onChange(of: focusedField) { _, newField in
                        withAnimation(.easeInOut(duration: 0.3)) {
                            proxy.scrollTo(newField, anchor: .center)
                        }
                    }
                }

                VStack(spacing: 8) {
                    CTAButton(title: "Add Trade", isEnabled: viewModel.isValid) {
                        if viewModel.addTrade() {
                            onTradeAdded?()
                            dismiss()
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom)
                }
            }
            .navigationTitle("Add Trade")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.hidden, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Add Trade")
                        .font(.headline.bold())
                        .foregroundStyle(Color.textPrimary)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showTickerSearch) {
                NavigationStack {
                    TickerSearchView(
                        viewModel: TickerSearchViewModel(networkManager: NetworkManager()),
                        onSelect: { ticker in
                            viewModel.ticker = ticker.symbol
                        }
                    )
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Capture your latest trade here")
                .font(.body)
                .foregroundColor(.textPrimary)

            Text("Enter the trade details and your analysis. This helps with later review and strategy.")
                .font(.caption)
                .foregroundColor(.textSecondary)
        }
        .padding(.vertical, 8)
    }

    private var basicInfoCard: some View {
        InfoCardView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Trade Info")
                    .font(.headline)
                    .foregroundStyle(Color.textPrimary)

                // MARK: - Basic Info
                HStack(alignment: .top, spacing: 12) {
                    // Ticker
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(alignment: .center, spacing: 4) {
                            infoTitleText("Ticker")

                            Button {
                                showTickerSearch = true
                            } label: {
                                HStack(alignment: .center, spacing: 4) {
                                    Text("Search")
                                        .font(.caption2)
                                        .foregroundStyle(Color.buttonPrimaryEnabled)
                                        .lineLimit(1)
                                    Image(systemName: "magnifyingglass")
                                        .font(.system(size: 10))
                                        .foregroundStyle(Color.buttonPrimaryEnabled)
                                }
                                .padding(.horizontal, 4)
                                .padding(.vertical, 2)
                                .background(
                                    Capsule()
                                        .fill(Color.backgroundPrimary)
                                )
                            }
                            .fixedSize()
                            .shadow(color: Color.black.opacity(0.1), radius: 2, y: 1)
                        }

                        RoundedTextField("SPY", text: $viewModel.ticker)
                            .textInputAutocapitalization(.characters)
                            .frame(maxWidth: 120)
                    }

                    Spacer()

                    // Timeframe
                    VStack(alignment: .trailing, spacing: 8) {
                        infoTitleText("Timeframe")
                        TimeframePicker(selection: $viewModel.timeframe)
                    }
                }

                // MARK: - Entry Exit Price
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 8) {
                        infoTitleText("Entry Price")
                        MoneyTextField(text: $viewModel.entryPrice, placeholder: "$0.00")
                            .focused($focusedField, equals: .entryPrice)
                            .id(FocusedField.entryPrice)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        infoTitleText("Exit Price")
                        MoneyTextField(text: $viewModel.exitPrice, placeholder: "$0.00")
                            .focused($focusedField, equals: .exitPrice)
                            .id(FocusedField.exitPrice)
                    }
                }

                // MARK: - Trade Direction
                VStack(alignment: .leading, spacing: 8) {
                    infoTitleText("Trade Direction")

                    Picker("Direction", selection: $viewModel.direction) {
                        Text(Direction.long.rawValue).tag(Direction.long)
                        Text(Direction.short.rawValue).tag(Direction.short)
                    }
                    .pickerStyle(.segmented)
                }

                // MARK: - Trade Result
                VStack(alignment: .leading, spacing: 8) {
                    infoTitleText("Trade Result")

                    Picker("Direction", selection: $viewModel.result) {
                        Text(TradeResult.win.rawValue).tag(TradeResult.win)
                        Text(TradeResult.breakEven.rawValue).tag(TradeResult.breakEven)
                        Text(TradeResult.loss.rawValue).tag(TradeResult.loss)
                    }
                    .pickerStyle(.segmented)
                }

                // MARK: - Exit Type
                VStack(alignment: .leading, spacing: 8) {
                    infoTitleText("Exit Type")
                    ExitTypePicker(selection: $viewModel.exitType)
                }

                // MARK: - Field Notes
                VStack(alignment: .leading, spacing: 4) {
                    infoTitleText("Note:")
                    infoTitleText("Ticker, timeframe, and prices are required fields.")
                }
            }
        }
    }

    private var strategyNotesCard: some View {
        InfoCardView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Strategy and Notes")
                    .font(.headline)
                    .foregroundStyle(Color.textPrimary)

                VStack(alignment: .leading) {
                    infoTitleText("Strategy")
                    RoundedTextField("e.g. Elliot Wave final leg", text: $viewModel.strategy)
                        .frame(maxWidth: .infinity)
                        .focused($focusedField, equals: .strategy)
                        .id(FocusedField.strategy)
                }

                VStack(alignment: .leading) {
                    infoTitleText("Notes")
                    RoundedTextField("e.g. Paired with Golden Cross", text: $viewModel.notes)
                        .frame(maxWidth: .infinity)
                        .focused($focusedField, equals: .notes)
                        .id(FocusedField.notes)
                }
            }
        }
    }

    private var extraInfoStack: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Trades added will only be stored offline on your device.")
                .font(.caption)
                .foregroundStyle(Color.textPrimary)
            Text("They will not be uploaded anywhere until further support.")
                .font(.caption)
                .foregroundStyle(Color.textPrimary)
        }
    }

    // MARK: - Helpers

    // Info Title Text for each input
    private func infoTitleText(_ text: String) -> some View {
        Text(text)
            .font(.caption)
            .foregroundStyle(Color.textPrimary)
    }
}
