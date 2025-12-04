//
//  EmptySearchView.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-29.
//

import SwiftUI

struct EmptySearchView: View {
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.buttonPrimaryDisabled)
                    .frame(width: 72, height: 72)

                Image(systemName: "magnifyingglass")
                    .font(.system(size: 28, weight: .medium))
                    .foregroundColor(Color.backgroundPrimary)
            }

            VStack(alignment: .center, spacing: 8) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(Color.textSecondary)

                Text(message)
                    .font(.caption)
                    .foregroundColor(Color.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
            }
        }
        .padding(.top, 100)
    }
}
