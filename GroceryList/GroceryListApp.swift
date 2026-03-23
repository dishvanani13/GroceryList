//
//  GroceryListApp.swift
//  GroceryList
//
//  Created by Disha Limbani on 2026-03-23.
//

import SwiftUI
import SwiftData

@main
struct GroceryListApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Item.self)
            }
    }
}
