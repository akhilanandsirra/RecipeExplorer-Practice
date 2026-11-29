import SwiftUI

struct RecipePaginationView: View {
    @StateObject private var viewModel = RecipePaginationViewModel(networkService: NetworkService())

    var body: some View {
        List {
            ForEach(viewModel.recipes) { recipe in
                RecipeRowView(recipe: recipe)
            }

            // The view shows page state and requests the next batch on a button tap.
            if viewModel.isLoading {
                ProgressView("Loading recipes...")
            } else if viewModel.hasMore {
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundStyle(.secondary)
                }

                Button(viewModel.errorMessage == nil ? "Load More" : "Retry") {
                    Task {
                        await viewModel.loadNextPage()
                    }
                }
            } else if viewModel.recipes.isEmpty {
                ContentUnavailableView("No Recipes", systemImage: "fork.knife")
            } else {
                Text("All recipes loaded")
                    .foregroundStyle(.secondary)
            }
        }
        .listStyle(.plain)
        // Opening Pages starts the first request. The footer button starts later ones.
        .task {
            await viewModel.loadNextPage()
        }
    }
}

#Preview {
    NavigationStack {
        RecipePaginationView()
            .navigationTitle("Discover")
    }
}
