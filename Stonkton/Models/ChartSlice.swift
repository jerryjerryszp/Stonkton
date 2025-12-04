//
//  ChartSlice.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-12-03.
//

import Foundation
import SwiftUI

struct ChartSlice: Identifiable, Equatable {
    let id = UUID()

    let label: String
    let value: Int
    let color: Color
}
