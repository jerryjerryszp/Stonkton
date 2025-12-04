//
//  TradeCell.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-12-01.
//

import SwiftUI

struct TradeCell: View {
    let trade: Trade

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top, spacing: 8) {
                tickerTitle
                Spacer()
                tagStack
            }

            HStack(alignment: .top, spacing: 8) {
                tradePrices
                Spacer()
                timeframeStack
            }

            VStack(alignment: .leading, spacing: 2) {
                if trade.exitType != .none {
                    HStack(alignment: .center, spacing: 4) {
                        infoTitleText("Exit Type:")
                        Text(trade.exitType.rawValue)
                            .font(.caption2).fontWeight(.semibold)
                            .foregroundStyle(Color.textSecondary)
                            .lineLimit(1)
                    }
                }

                if trade.strategy.isEmpty.isFalse {
                    HStack(alignment: .center, spacing: 4) {
                        infoTitleText("Strategy:")
                        Text(trade.strategy)
                            .font(.caption2).fontWeight(.semibold)
                            .foregroundStyle(Color.textSecondary)
                            .lineLimit(1)
                    }
                }
            }
        }
        .padding(16)
    }

    // MARK: - Ticker Title
    var tickerTitle: some View {
        Text(trade.ticker)
            .font(.body).fontWeight(.semibold)
            .foregroundStyle(Color.textPrimary)
            .lineLimit(1)
    }

    // MARK: - Tag Stack
    var tagStack: some View {
        HStack(alignment: .center, spacing: 8) {
            infoTag(
                text: trade.direction.rawValue,
                textColor: Color.textSecondary,
                tagColor: Color.backgroundPrimary
            )

            infoTag(
                text: trade.result.rawValue,
                textColor: Color.white,
                tagColor: trade.result.badgeColor
            )
        }
    }

    // MARK: - Trade Prices
    var tradePrices: some View {
        HStack(alignment: .top, spacing: 4) {
            VStack(alignment: .leading, spacing: 2) {
                infoTitleText("Entry price")
                Text(trade.entryPrice)
                    .font(.caption).fontWeight(.semibold)
                    .foregroundStyle(Color.textPrimary)
                    .lineLimit(1)
            }
            .frame(width: 100, alignment: .leading)

            VStack(alignment: .leading, spacing: 2) {
                infoTitleText("Exit price")
                Text(trade.exitPrice)
                    .font(.caption).fontWeight(.semibold)
                    .foregroundStyle(Color.textPrimary)
                    .lineLimit(1)
            }
            .frame(maxWidth: 100, alignment: .leading)
        }
    }

    // MARK: - Timeframe
    private var timeframeStack: some View {
        VStack(alignment: .trailing, spacing: 2) {
            infoTitleText("Timeframe")
            Text(trade.timeframe.rawValue)
                .font(.caption).fontWeight(.semibold)
                .foregroundStyle(Color.textPrimary)
        }
    }

    // MARK: - Helpers

    /// Info Title Text for each input
    private func infoTitleText(_ text: String) -> some View {
        Text(text)
            .font(.caption2)
            .foregroundStyle(Color.textSecondary)
    }

    /// info tag
    private func infoTag(
        text: String,
        textColor: Color,
        tagColor: Color
    ) -> some View {
        Text(text)
            .font(.caption).fontWeight(.semibold)
            .foregroundStyle(textColor)
            .frame(minWidth: 28)
            .padding(.vertical, 2)
            .padding(.horizontal, 8)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(tagColor)
                    .shadow(color: .black.opacity(0.2), radius: 2, y: 1)
            )
    }
}
