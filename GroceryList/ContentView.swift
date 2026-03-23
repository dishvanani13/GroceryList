//
//  ContentView.swift
//  GroceryList
//
//  Created by Disha Limbani on 2026-03-23.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(items) { item in
                    Text(item.title)
                }
            }
            .navigationTitle("Grocery List")
            .overlay {
                if items.isEmpty{
                    ContentUnavailableView("Empty Cart", systemImage: "cart.circle", description: Text("Add items to your cart to see them here."))
                }
            }
        }
    }
}

#Preview ("Sample data") {
    let sampledata: [Item] = [
        Item(title: "Apple", isChecked: false),
        Item(title: "potato", isChecked: true),
        Item(title: "bread", isChecked: false),
        Item(title: "Lentils", isChecked: false),
    ]
    return ContentView()
}

#Preview ("Empty List"){
    ContentView()
        .modelContainer(for: Item.self , inMemory: true)
}
