//
//  Strategy.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-30.
//

import SwiftData

@Model
final class Strategy {
    @Attribute(.unique) var name: String
    var rules: String?

    init(name: String, rules: String? = nil) {
        self.name = name
        self.rules = rules
    }
}
