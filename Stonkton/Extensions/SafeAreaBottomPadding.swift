//
//  SafeAreaBottomPadding.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-25.
//

import Combine
import SwiftUI

struct SafeAreaBottomPadding: ViewModifier {
    let extraPadding: CGFloat

    init(extraPadding: CGFloat = 0) {
        self.extraPadding = extraPadding
    }

    func body(content: Content) -> some View {
        GeometryReader { proxy in
            content
                .padding(.bottom, max(20, proxy.safeAreaInsets.bottom) + extraPadding)
        }
    }
}

extension View {
    func safeAreaBottomPadding(_ extraPadding: CGFloat = 0) -> some View {
        modifier(SafeAreaBottomPadding(extraPadding: extraPadding))
    }
}

extension Publishers {
    static var keyboardHeight: AnyPublisher<CGFloat, Never> {
        let willShow = NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)
            .map { $0.userInfo![UIResponder.keyboardFrameEndUserInfoKey] as! CGRect }
            .map { $0.height }

        let willHide = NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)
            .map { _ in CGFloat(0) }

        return MergeMany(willShow, willHide)
            .eraseToAnyPublisher()
    }
}
