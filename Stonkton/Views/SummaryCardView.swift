//
//  SummaryCardView.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-12-02.
//

import Charts
import SwiftUI

struct SummaryCardView: View {
    var totalCount: Int
    var longCount: Int
    var shortCount: Int

    var totalWinRate: String
    var longWinRate: String
    var shortWinRate: String

    var slices: [ChartSlice]

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Stonkton stats")
                .font(.caption2).fontWeight(.semibold)
                .foregroundColor(Color.textSecondary)

            InfoCardView {
                if totalCount == 0 {
                    emptyView
                } else {
                    HStack(alignment: .center, spacing: 20) {
                        chartStack
                        statsStack
                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(.horizontal, 16)
    }

    // MARK: - Empty View

    var emptyView: some View {
        VStack(alignment: .center, spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.backgroundPrimary)
                    .frame(width: 72, height: 72)

                Image(systemName: "chart.pie.fill")
                    .font(.system(size: 28, weight: .medium))
                    .foregroundColor(Color.buttonPrimaryDisabled)
            }

            VStack(alignment: .center, spacing: 4) {
                Text("Personal stats show here")
                    .font(.subheadline).fontWeight(.semibold)
                    .foregroundStyle(Color.textPrimary)
                Text("Start by adding a trade")
                    .font(.caption)
                    .foregroundStyle(Color.textPrimary)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 150)
    }

    // MARK: - Chart

    var chartStack: some View {
        ZStack {
            Chart(slices) { slice in
                SectorMark(
                    angle: .value("Value", slice.value),
                    innerRadius: .ratio(0.6),
                    angularInset: 2
                )
                .foregroundStyle(slice.color)
                .annotation(position: .overlay) {
                    Text("\(Int(slice.value))")
                        .font(.caption2)
                        .foregroundColor(.white)
                }
            }
            .chartLegend(.hidden)
            .frame(width: 128, height: 128)

            VStack(alignment: .center, spacing: 2) {
                Text("Win rate")
                    .font(.caption)
                    .foregroundStyle(Color.textSecondary)
                Text("\(totalWinRate)")
                    .font(.body).fontWeight(.semibold)
                    .foregroundStyle(Color.textPrimary)
            }
        }
    }

    // MARK: - Stats

    var statsStack: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Trade count:")
                    .font(.caption)
                    .foregroundStyle(Color.textPrimary)

                statsLine(info: "Total trades: ", value: "\(totalCount)")
                statsLine(info: "Long trades: ", value: "\(longCount)")
                statsLine(info: "Short trades: ", value: "\(shortCount)")
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("Win rates:")
                    .font(.caption)
                    .foregroundStyle(Color.textPrimary)

                statsLine(info: "Total win rate: ", value: "\(totalWinRate)")
                statsLine(info: "Long win rate: ", value: "\(longWinRate)")
                statsLine(info: "short win rate: ", value: "\(shortWinRate)")
            }
        }
    }

    // MARK: - Helpers

    private func statsLine(info: String, value: String) -> some View {
        HStack(alignment: .center, spacing: 2) {
            Text(info)
                .font(.caption)
                .foregroundStyle(Color.textSecondary)
            Text(value)
                .font(.caption).fontWeight(.semibold)
                .foregroundStyle(Color.textPrimary)
        }
    }
}
