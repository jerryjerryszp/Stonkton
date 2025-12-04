//
//  Bool+Convenience.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-25.
//

import Foundation

public extension Bool {
    var isFalse: Bool {
        !self
    }
}

public extension Optional where Wrapped == Bool {
    /// Returns true if the optional value is true
    var isTrue: Bool {
        switch self {
        case .some(let value):
            value
        case .none:
            false
        }
    }

    /// Returns true if the optional value is false
    var isFalse: Bool {
        switch self {
        case .some(let value):
            !value
        case .none:
            false
        }
    }

    /// Returns true if the optional value is either nil or true
    var isNotFalse: Bool {
        switch self {
        case .some(let value):
            value
        case .none:
            true
        }
    }

    /// Returns true if the optional value is either nil or false
    var isNotTrue: Bool {
        switch self {
        case .some(let value):
            !value
        case .none:
            true
        }
    }
}
