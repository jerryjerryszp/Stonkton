//
//  PriceTextField.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-29.
//

import SwiftUI
import UIKit

// This unfortunately did not work at all, shame on you SwiftUI
struct PriceTextField: View {
    @Binding var value: String
    let placeholder: String
    @State private var prevFormattedValue: String = ""

    var body: some View {
        TextField(placeholder, text: $value)
            .keyboardType(.decimalPad)
            .font(.body)
            .foregroundStyle(Color.textPrimary)
            .onChange(of: value) { _, newValue in
                let formattedValue = newValue.moneyAmountFormatted()

                if formattedValue != prevFormattedValue {
                    prevFormattedValue = formattedValue
                    value = formattedValue
                }
            }
    }
}

/// A UITextField-backed money field with live formatting:
/// - Leading `$` prefix
/// - Only digits and one decimal separator allowed
/// - Max 4 decimal places
/// - No multi leading zeros (except "0.xxx")
struct MoneyTextField: UIViewRepresentable {
    @Binding var text: String
    var placeholder: String = ""
    var font: UIFont = .preferredFont(forTextStyle: .body)

    func makeUIView(context: Context) -> UITextField {
        let textField = UITextField()
        textField.keyboardType = .decimalPad
        textField.placeholder = placeholder
        textField.font = font
        textField.borderStyle = .roundedRect
        textField.delegate = context.coordinator
        textField.text = formattedOrEmpty(text)

        // Ensure cursor starts at end
        DispatchQueue.main.async {
            let end = textField.endOfDocument
            textField.selectedTextRange = textField.textRange(from: end, to: end)
        }

        return textField
    }

    func updateUIView(_ uiView: UITextField, context: Context) {
        let formatted = formattedOrEmpty(text)

        if uiView.text != formatted {
            uiView.text = formatted
        }

        uiView.font = font
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    // Helper to ensure the text always starts with $
    private func formattedOrEmpty(_ s: String) -> String {
        if s.isEmpty { return "" }
        return s.hasPrefix("$") ? s : "$" + s
    }

    // MARK: - Coordinator (UITextFieldDelegate)
    /// Having the coordinator inside of the struct allows capturing of @Binding correctly
    /// You can't access the @Binding from a standalone class, it will result in error/crash
    /// The nested class has full access to the struct's @Binding via closure capture
    /// This ensures that each UIViewRepresentable gets its own Coordinator
    final class Coordinator: NSObject, UITextFieldDelegate {
        let parent: MoneyTextField

        init(parent: MoneyTextField) {
            self.parent = parent
            super.init()
        }

        func textFieldDidBeginEditing(_ textField: UITextField) {
            // when editing start, show dollar sign
            if (textField.text ?? "").isEmpty {
                textField.text = "$"
                // move cursor after $ by offset 1
                if let position = textField.position(from: textField.beginningOfDocument, offset: 1) {
                    textField.selectedTextRange = textField.textRange(from: position, to: position)
                }
            }
        }

        func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            // Current text in UITextField
            let currentText = textField.text ?? ""

            // Compute prospective text
            guard let textRange = Range(range, in: currentText) else { return false }
            var prospective = currentText.replacingCharacters(in: textRange, with: string)

            // Remove any spaces
            prospective = prospective.replacingOccurrences(of: " ", with: "")

            // Ensure $ is present at front - keep $ out of numeric processing
            let hasDollar = prospective.hasPrefix("$")
            if hasDollar.isFalse {
                prospective = "$" + prospective
            }
            // Work only on the numeric part (after $)
            var numeric = String(prospective.dropFirst()) // may be empty

            // If user tries to delete $ prefix, stop them from removing it
            if range.location == 0 && string.isEmpty {
                // prevent removing leading $
                return false
            }

            // If user typed only "$" or cleared to "$", allow it (no numeric)
//            if numeric.isEmpty {
//                parent.text = "$"
//                textField.text = "$"
//                // set caret after $
//                if let pos = textField.position(from: textField.beginningOfDocument, offset: 1) {
//                    textField.selectedTextRange = textField.textRange(from: pos, to: pos)
//                }
//                return false
//            }

            // Remove all characters except digits and dot
            // Could happen if copy paste
            numeric = numeric.filter { "0123456789.".contains($0) }

            // If user types leading dot (".25"), convert to "0.25"
            if numeric.first == "." {
                numeric = "0" + numeric
            }

            // Prevent more than one decimal point
            let dotCount = numeric.filter { $0 == "." }.count
            if dotCount > 1 {
                // block the newly typed dot
                return false
            }

            // Enforce max 4 decimal places
            if let dotIndex = numeric.firstIndex(of: ".") {
                // every digit after the dotIndex
                let decimals = numeric[numeric.index(after: dotIndex)...]
                if decimals.count > 4 {
                    // prevent typing beyond 4 decimals
                    return false
                }
            }

            // Prevent multiple leading zeros like "00012" -> "12"
            // Keep "0" or "0.xxx"
            while numeric.count > 1 && numeric.first == "0" && numeric[numeric.index(numeric.startIndex, offsetBy: 1)] != "." {
                numeric.removeFirst()
            }

            // Final formatted text
            let formatted = "$" + numeric

            // Update binding and textfield text
            parent.text = formatted
            textField.text = formatted

            // Calculate new cursor position:
            // place it logically after the character the user inserted (end of numeric)
            // try to preserve natural typing, put cursor at end of numeric input.
            if let endPosition = textField.position(from: textField.beginningOfDocument, offset: formatted.count) {
                textField.selectedTextRange = textField.textRange(from: endPosition, to: endPosition)
            }

            // We handled the change
            return false
        }

        // Dismissal: ensure the binding has a consistent $ prefix even after resigning
        func textFieldDidEndEditing(_ textField: UITextField) {
            var currentText = textField.text ?? ""

            if currentText == "$" {
                currentText = ""
                parent.text = currentText
                textField.text = currentText
                return
            }

            if currentText.hasPrefix("$").isFalse {
                currentText = "$" + currentText
            }

            parent.text = currentText
            textField.text = currentText
        }
    }
}

