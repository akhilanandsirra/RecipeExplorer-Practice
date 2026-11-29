import Foundation
import SwiftUI

struct RecipeFavoritesView: View {
    private static let favoritesKey = "favoriteRecipeIDs"

    let recipes: [Recipe]

    // Restore the saved IDs when this view opens. @State updates the hearts and list.
    @State private var favoriteIDs = UserDefaults.standard.array(forKey: favoritesKey) as? [Int] ?? []
    @State private var favoritesOnly = false

    // Compare saved IDs with the fetched list to decide which rows to show.
    private var visibleRecipes: [Recipe] {
        guard favoritesOnly else { return recipes }
        return recipes.filter { favoriteIDs.contains($0.id) }
    }

    var body: some View {
        List {
            Toggle("Favorites only", isOn: $favoritesOnly)

            if visibleRecipes.isEmpty {
                ContentUnavailableView("No Favorites", systemImage: "heart")
            }

            ForEach(visibleRecipes) { recipe in
                let isFavorite = favoriteIDs.contains(recipe.id)

                HStack {
                    RecipeRowView(recipe: recipe)

                    Button {
                        toggleFavorite(recipe.id)
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundStyle(.red)
                            .frame(minWidth: 44, minHeight: 44)
                    }
                    // Give the heart its own tap action alongside the row's navigation link.
                    .buttonStyle(.borderless)
                    .accessibilityLabel(
                        isFavorite ? "Remove \(recipe.name) from favorites" : "Add \(recipe.name) to favorites"
                    )
                }
            }
        }
        .listStyle(.plain)
    }

    // Save the IDs after every change. If other screens need favorites, move
    // favoriteIDs and the load/save logic into a shared view model.
    private func toggleFavorite(_ recipeID: Int) {
        if favoriteIDs.contains(recipeID) {
            favoriteIDs.removeAll { $0 == recipeID }
        } else {
            favoriteIDs.append(recipeID)
        }

        UserDefaults.standard.set(favoriteIDs, forKey: Self.favoritesKey)
    }
}

#Preview {
    NavigationStack {
        RecipeFavoritesView(recipes: [.mock])
            .navigationTitle("Discover")
    }
    .preferredColorScheme(.dark)
}
