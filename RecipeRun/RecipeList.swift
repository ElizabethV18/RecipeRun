//
//  RecipeList.swift
//  RecipeRun
//
//  Created by Elizabeth Vaca on 11/29/26.
//

import Foundation

struct RecipeList: Codable {
    var name: String
    var recipes: [RecipeItem]
}
