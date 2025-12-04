//
//  InfoCardView.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-25.
//

import SwiftUI

struct InfoCardView<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            content
        }
        .padding(16)
        .background(Color.backgroundCard)
        .clipShape(.rect(cornerRadius: 12))
        .shadow(color: Color.black.opacity(0.06), radius: 10, x: 0, y: 4)
    }
}
