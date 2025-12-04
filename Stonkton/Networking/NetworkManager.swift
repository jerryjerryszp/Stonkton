//
//  NetworkManager.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-27.
//

import Foundation

protocol NetworkManagerProtocol {
    func searchTickers(query: String) async throws -> [FMPTicker]
}

final class NetworkManager: NetworkManagerProtocol {
    private let apiKey: String = "ruZidtZ9K3j2QmRiFugSlLIp3GiZzTO4"

    func searchTickers(query: String) async throws -> [FMPTicker] {
        guard let url = URL(string: "https://financialmodelingprep.com/stable/search-name?query=\(query)&apikey=\(apiKey)") else {
            return []
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        return try JSONDecoder().decode([FMPTicker].self, from: data)
    }
}
