//
//  RecipeManager.swift
//  RecipeRun
//
//  Created by Elizabeth Vaca on 11/22/26.
//

import Foundation

class RecipeManager {
    
    static let shared = RecipeManager()
    private let recipesKey = "SavedRecipes"
    private let listsKey = "SavedLists"
    
    func saveRecipe(_ recipe: RecipeItem) {
        var currentRecipes = getRecipes()
        currentRecipes.append(recipe)
        
        if let encoded = try? JSONEncoder().encode(currentRecipes) {
            
            UserDefaults.standard.set(encoded, forKey: recipesKey)
            print("Successfully saved! Total recipes: \(currentRecipes.count)")
        }
    }
    
    func getRecipes() -> [RecipeItem] {
        if let data = UserDefaults.standard.data(forKey: recipesKey),
           let recipes = try? JSONDecoder().decode([RecipeItem].self, from: data) {
            return recipes
        }
        return []
    }
    
    func saveLists(_ lists: [RecipeList]) {
        if let encoded = try?
            JSONEncoder().encode(lists) {
            
            UserDefaults.standard.set(encoded, forKey: listsKey)
            print("Successfully saved! Total lists: \(lists.count)")
        }
    }
    
    func deleteRecipe(_ recipeToDelete: RecipeItem) {
        var currentRecipes = getRecipes()
        if let index = currentRecipes.firstIndex(where: {$0.title == recipeToDelete.title }) {
            currentRecipes.remove(at: index)
            
            if let encoded = try?
                JSONEncoder().encode(currentRecipes) {
                
                UserDefaults.standard.set(encoded, forKey: recipesKey)
            }
        }
        
        var currentLists = getLists()
        
        for i in 0..<currentLists.count {
            
            currentLists[i].recipes.removeAll(where : { $0.title == recipeToDelete.title })
        }
        saveLists(currentLists)
    }
    
    func getLists() -> [RecipeList] {
        if let data = UserDefaults.standard.data(forKey: listsKey),
           let lists = try?
            JSONDecoder().decode([RecipeList].self, from: data) {
            return lists
        }
        return [
            RecipeList(name: "Weeknight Dinner", recipes: []), RecipeList(name: "Baking", recipes: []), RecipeList(name: "Holiday Meals", recipes: [])
        ]
    }
    
    func updateLists(_ lists: [RecipeList])
    {
        saveLists(lists)
    }
    
    func deleteList(at index: Int) {
        var currentLists = getLists()
        currentLists.remove(at: index)
        saveLists(currentLists)
    }
}
