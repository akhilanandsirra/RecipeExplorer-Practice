import SwiftUI

struct RecipeSearchView: View {
    let recipes: [Recipe]

    // View state. Keep the query in @State while only this screen needs it.
    @State private var searchText = ""

    // Derived data. An empty query shows every recipe. If the query needs to be
    // shared, move searchText and matchingRecipes into the view model together.
    private var matchingRecipes: [Recipe] {
        guard !searchText.isEmpty else { return recipes }

        return recipes.filter {
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        List(matchingRecipes) { recipe in
            RecipeRowView(recipe: recipe)
        }
        .listStyle(.plain)
        // View code. SwiftUI writes typed text through the $searchText binding.
        .searchable(text: $searchText, prompt: "Search Recipes")
    }
}

#Preview {
    NavigationStack {
        RecipeSearchView(recipes: [.mock])
            .navigationTitle("Discover")
    }
    .preferredColorScheme(.dark)
}
