//
//  MoneyAmountFormatted.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-29.
//

import Foundation

extension String {
    func moneyAmountFormatted() -> String {
        var textFormatted = self

        // remove $ or spaces

        // allow only digits and decimal
        textFormatted = self.filter { "0123456789.".contains($0) }

        // prevent more than one decimal
        let decimalCount = textFormatted.filter { $0 == "." }.count
        if decimalCount > 1 {
            textFormatted.removeLast()
        }

        // limit to 4 decimal places
        if let dotIndex = textFormatted.firstIndex(of: ".") {
            let decimals = textFormatted[textFormatted.index(after: dotIndex)...]
            if decimals.count > 4 {
                textFormatted = String(textFormatted.prefix(textFormatted.distance(from: textFormatted.startIndex, to: dotIndex) + 5))
            }
        }

        // prevent leading zeros like 00001.69
        if textFormatted.hasPrefix("0"),
           textFormatted.count > 1,
           textFormatted.hasPrefix("0.").isFalse {
            // strip all leading zeros
            while textFormatted.hasPrefix("0") && !textFormatted.hasPrefix("0.") {
                textFormatted.removeFirst()
            }
        }

        // add dollar sign
        return "$" + textFormatted
    }
}
