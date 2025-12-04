//
//  RoundedTextField.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-28.
//

import SwiftUI

struct RoundedTextField: View {
    @Binding var text: String
    let placeholder: String

    @FocusState private var isFocused: Bool

    init(_ placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        self._text = text
    }

    var body: some View {
        TextField(placeholder, text: $text)
            .focused($isFocused)
            .padding(.horizontal, 8)
            .padding(.vertical, 6)
            .font(.subheadline)
            .foregroundStyle(Color.textPrimary)
            .background (
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.white)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .strokeBorder(
                        .gray,
                        lineWidth: 0.5,
                        opacity: isFocused ? 1 : 0.4
                    )
            )
            .animation(.easeInOut(duration: 0.2), value: isFocused)
    }
}

extension Shape {
    func strokeBorder(_ color: Color, lineWidth: CGFloat = 1, opacity: Double = 1) -> some View {
        self.stroke(color.opacity(opacity), lineWidth: lineWidth)
    }
}
