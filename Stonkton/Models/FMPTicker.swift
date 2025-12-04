//
//  FMPTicker.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-27.
//

struct FMPTicker: Codable, Identifiable {
    let symbol: String
    let name: String
    let currency: String
    let exchangeFullName: String
    let exchange: String

    var id: String { "\(symbol)-\(exchange)" }
}
