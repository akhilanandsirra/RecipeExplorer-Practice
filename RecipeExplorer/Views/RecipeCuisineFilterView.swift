import SwiftUI

struct RecipeCuisineFilterView: View {
    let recipes: [Recipe]

    // View state. A nil selection represents All cuisines.
    @State private var selectedCuisine: String?

    // Derived data. Use the loaded recipes to build unique, ordered choices.
    // For a shared filter, move the selection and both computed lists into the view model.
    private var cuisines: [String] {
        Set(recipes.map(\.cuisine)).sorted()
    }

    private var matchingRecipes: [Recipe] {
        guard let selectedCuisine else { return recipes }

        return recipes.filter { $0.cuisine == selectedCuisine }
    }

    var body: some View {
        List(matchingRecipes) { recipe in
            RecipeRowView(recipe: recipe)
        }
        .listStyle(.plain)
        // View code. Picker tags match the binding's String? type, including All.
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Picker("Cuisine", selection: $selectedCuisine) {
                        Text("All").tag(nil as String?)
                        ForEach(cuisines, id: \.self) { cuisine in
                            Text(cuisine).tag(Optional(cuisine))
                        }
                    }
                } label: {
                    Label("Cuisine", systemImage: "line.3.horizontal.decrease.circle")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        RecipeCuisineFilterView(recipes: [.mock])
            .navigationTitle("Discover")
    }
    .preferredColorScheme(.dark)
}
