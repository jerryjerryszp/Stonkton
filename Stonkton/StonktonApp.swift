//
//  StonktonApp.swift
//  Stonkton
//
//  Created by Jerry Shi on 2025-12-03.
//

import SwiftUI
import SwiftData

@main
struct StonktonApp: App {
//    var sharedModelContainer: ModelContainer = {
//        let schema = Schema([
//            Item.self,
//        ])
//        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
//
//        do {
//            return try ModelContainer(for: schema, configurations: [modelConfiguration])
//        } catch {
//            fatalError("Could not create ModelContainer: \(error)")
//        }
//    }()

    var body: some Scene {
        WindowGroup {
            RootEntryView()
        }
        .modelContainer(for: Trade.self)
    }
}

struct RootEntryView: View {
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        let tradeStore = TradeStore(modelContext: modelContext)
        let viewModel = TradeListViewModel(tradeStore: tradeStore, modelContext: modelContext)
        TradeListView(viewModel: viewModel)
    }
}
