import SwiftUI

struct RecipeSortView: View {
    private enum SortOption: String, CaseIterable {
        case none = "Default"
        case rating = "Rating"
        case name = "Name"
        case preparationTime = "Preparation Time"
    }

    let recipes: [Recipe]

    // View state. The picker updates this selection through its binding.
    @State private var sortOption: SortOption = .none

    // Derived data. Sorting returns a new array and preserves the fetched order
    // for Default. To share sorting across screens, move SortOption, sortOption,
    // and sortedRecipes into the view model.
    private var sortedRecipes: [Recipe] {
        switch sortOption {
        case .none:
            return recipes
        case .rating:
            return recipes.sorted { $0.rating > $1.rating }
        case .name:
            return recipes.sorted {
                $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
            }
        case .preparationTime:
            return recipes.sorted { $0.prepTimeMinutes < $1.prepTimeMinutes }
        }
    }

    var body: some View {
        List(sortedRecipes) { recipe in
            RecipeRowView(recipe: recipe)
        }
        .listStyle(.plain)
        // View code. Each tag gives the picker the SortOption behind the label.
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Picker("Sort By", selection: $sortOption) {
                        ForEach(SortOption.allCases, id: \.self) { option in
                            Text(option.rawValue).tag(option)
                        }
                    }
                } label: {
                    Label("Sort By", systemImage: "arrow.up.arrow.down")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        RecipeSortView(recipes: [.mock])
            .navigationTitle("Discover")
    }
    .preferredColorScheme(.dark)
}
