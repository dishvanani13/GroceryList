//
//  SwiftData.swift
//  GroceryList
//
//  Created by Disha Limbani on 2026-03-23.
//

import Foundation
import SwiftData

@Model
class Item{
    var title: String
    var isChecked: Bool
    
    init(title: String, isChecked: Bool){
        self.title = title
        self.isChecked = isChecked
    }
}
