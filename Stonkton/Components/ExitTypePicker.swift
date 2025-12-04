//
//  ExitTypePicker.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-30.
//

import SwiftUI

struct ExitTypePicker: View {
    @Binding var selection: ExitType
    @State private var isExpanded: Bool = false

    private let columns = [GridItem(.flexible())]

    private let exitTypes: [ExitType] = [
        .autoTriggeredTakeProfit,
        .autoTriggeredStopLoss,
        .manuallyTriggeredTakeProfit,
        .manuallyTriggeredStopLoss,
        .none
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                withAnimation(.spring(response: 0.25, dampingFraction: 0.9)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Text(selection.rawValue)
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
            .shadow(color: Color.black.opacity(0.1), radius: 2, y: 1)

            if isExpanded {
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(exitTypes, id: \.self) { exitType in
                        exitTypeCell(exitType)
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

    private func exitTypeCell(_ exitType: ExitType) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(selection == exitType ? Color.buttonPrimaryEnabled : Color.clear)
            Text(exitType.rawValue)
                .font(.subheadline)
                .lineLimit(1)
                .foregroundStyle(selection == exitType ? .white : Color.textPrimary)
                .padding(.horizontal, 8)
        }
        .frame(maxWidth: .infinity, idealHeight: 32)
        .contentShape(.rect)
        .onTapGesture {
            selection = exitType

            Task {
                try? await Task.sleep(nanoseconds: 200_000_000)
                withAnimation(.spring(response: 0.25, dampingFraction: 0.825)) {
                    isExpanded = false
                }
            }
        }
    }
}
