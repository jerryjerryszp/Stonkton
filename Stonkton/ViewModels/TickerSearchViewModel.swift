//
//  TickerSearchViewModel.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-11-27.
//

import SwiftUI
import SwiftData
import Combine

@MainActor
final class TickerSearchViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var results: [FMPTicker] = []
    @Published var isLoading: Bool = false

    private let networkManager: NetworkManagerProtocol
    private var searchTask: Task<Void, Never>?

    init(networkManager: NetworkManagerProtocol) {
        self.networkManager = networkManager
    }

    func onSearchTextChanged() {
        searchTask?.cancel()

        guard searchText.isEmpty.isFalse else {
            results = []
            return
        }

        searchTask = Task {
            try? await Task.sleep(nanoseconds: 300_000_000) // debounce 0.3s
            await search()
        }
    }

    // async search for network call
    private func search() async {
        isLoading = true
        defer { isLoading = false }

        do {
            results = try await networkManager.searchTickers(query: searchText)
        } catch {
            results = []
            print("search failed: \(error.localizedDescription)")
        }
    }
}
