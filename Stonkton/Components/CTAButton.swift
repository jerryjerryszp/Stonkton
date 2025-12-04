//
//  CTAButton.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-25.
//

import SwiftUI

struct CTAButton: View {
    let title: String
    var isEnabled: Bool = true
    var action: () -> Void

    @State private var pressed = false

    var body: some View {
        Button {
            withAnimation(.easeOut(duration: 0.12)) {
                pressed = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.08) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    pressed = false
                }
                if isEnabled {
                    action()
                }
            }
        } label: {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(isEnabled ? Color.buttonPrimaryEnabled : Color.buttonPrimaryDisabled)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .scaleEffect(pressed ? 0.98 : 1.0)
                .shadow(
                    color: Color.black.opacity(0.1),
                    radius: isEnabled ? 6 : 3,
                    x: 0,
                    y: 3
                )
        }
        .disabled(isEnabled.isFalse)
    }
}
