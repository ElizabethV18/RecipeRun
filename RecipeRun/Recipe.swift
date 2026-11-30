//
//  Recipe.swift
//  RecipeRun
//
//  Created by Elizabeth Vaca on 11/22/26.
//
import Foundation

struct RecipeItem: Codable {
    var title: String
    var cookTime: Int
    var servings: Int
    var ingredients: String
    var instructions: String
}
