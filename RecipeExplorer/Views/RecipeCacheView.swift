import SwiftUI

struct RecipeCacheView: View {
    let recipes: [Recipe]

    var body: some View {
        List(recipes) { recipe in
            CachedRecipeRowView(recipe: recipe)
        }
        .listStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        RecipeCacheView(recipes: [.mock])
            .navigationTitle("Discover")
    }
}
