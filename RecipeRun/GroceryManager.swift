//
//  GroceryManager.swift
//  RecipeRun
//
//  Created by Elizabeth Vaca on 11/29/26.
//

import Foundation

class GroceryManager {
    static let shared = GroceryManager()
    private let groceryKey = "SavedGroceries"
    
    func saveGroceries(_ items: [String]) {
        UserDefaults.standard.set(items, forKey: groceryKey)
    }
    
    func getGroceries() -> [String] {
        return
        UserDefaults.standard.stringArray(forKey: groceryKey) ?? []
    }
    
    func addIngredientsToGroceryList(from recipe: RecipeItem) {
        var currentGroceries = getGroceries()
        
        let newIngredients = recipe.ingredients.components(separatedBy: .newlines)
        
        for ingredient in newIngredients {
            let trimmed = ingredient.trimmingCharacters(in: .whitespacesAndNewlines)
            
            if !trimmed.isEmpty && !currentGroceries.contains(trimmed) {
                currentGroceries.append(trimmed)
            }
        }
        saveGroceries(currentGroceries)
    }
}
