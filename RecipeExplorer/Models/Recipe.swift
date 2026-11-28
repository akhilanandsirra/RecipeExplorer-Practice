//
//  Recipe.swift
//  RecipeExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//

import Foundation

struct RecipeResponse: Decodable {
    let recipes: [Recipe]
    let total: Int
    let skip: Int
    let limit: Int
}

struct Recipe: Decodable, Identifiable {
    let id: Int
    let name: String
    let image: String
    let rating: Double
    let cuisine: String
    let prepTimeMinutes: Int
    let cookTimeMinutes: Int

    var totalTime: Int {
        prepTimeMinutes + cookTimeMinutes
    }
}

extension Recipe {
    static let mock = Recipe(
        id: 1,
        name: "Margherita Pizza",
        image: "https://cdn.dummyjson.com/recipe-images/1.webp",
        rating: 4.8,
        cuisine: "Italian",
        prepTimeMinutes: 15,
        cookTimeMinutes: 45
    )
}
