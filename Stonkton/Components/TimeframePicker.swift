//
//  TimeframePicker.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-28.
//

import SwiftUI

struct TimeframePicker: View {
    @Binding var selection: Timeframe
    @State private var isExpanded: Bool = false

    private let columns = [
        GridItem(.flexible(), spacing: 32),
        GridItem(.flexible(), spacing: 32),
        GridItem(.flexible(), spacing: 32),
        GridItem(.flexible(), spacing: 32)
    ]

    private let timeframes: [Timeframe] = [
        .oneMinute, .fiveMinutes, .fifteenMinutes, .thirtyMinutes,
        .oneHour, .twoHours, .fourHours, .oneDay,
        .oneWeek, .oneMonth
    ]

    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            Button {
                withAnimation(.spring(response: 0.25, dampingFraction: 0.9)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Text(selection.displayName)
                        .font(.body)
                        .foregroundStyle(Color.textPrimary)
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Color.textPrimary)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 8)
                .background(Color.backgroundPrimary)
                .cornerRadius(8)
                .animation(nil, value: isExpanded)
            }
            .shadow(color: .black.opacity(0.1), radius: 2, y: 1)

            if isExpanded {
                LazyVGrid(columns: columns, spacing: 0) {
                    ForEach(timeframes, id: \.self) { timeframe in
                        timeframeCell(timeframe)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .transition(.opacity.combined(with: .scale(0.95)))
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.backgroundPrimary)
                )
            }
        }
    }

    private func timeframeCell(_ timeframe: Timeframe) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(selection == timeframe ? Color.buttonPrimaryEnabled : Color.clear)
            Text(timeframe.rawValue)
                .font(.subheadline)
                .lineLimit(1)
                .foregroundStyle(selection == timeframe ? .white : Color.textPrimary)
        }
        .frame(width: 44, height: 32)
        .contentShape(.rect)
        .onTapGesture {
            selection = timeframe

            Task {
                try? await Task.sleep(nanoseconds: 200_000_000)
                withAnimation(.spring(response: 0.25, dampingFraction: 0.825)) {
                    isExpanded = false
                }
            }
        }
    }
}
