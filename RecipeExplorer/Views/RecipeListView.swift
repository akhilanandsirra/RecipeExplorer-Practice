//
//  RecipeListView.swift
//  RecipeExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//


import SwiftUI

struct RecipeListView: View {

    @StateObject private var viewModel = RecipeViewModel(networkService: NetworkService())

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading &&
                    viewModel.recipes.isEmpty {

                    ProgressView("Loading recipes...")

                } else if let error = viewModel.errorMessage,
                          viewModel.recipes.isEmpty {

                    VStack(spacing: 16) {

                        Text(error)
                            .foregroundStyle(.secondary)

                        Button("Retry") {
                            Task {
                                await viewModel.fetchRecipes()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }

                } else if viewModel.recipes.isEmpty {

                    ContentUnavailableView(
                        "No Recipes",
                        systemImage: "fork.knife"
                    )

                } else {

//                    List(viewModel.recipes) { recipe in
//                        RecipeRowView(recipe: recipe)
//                    }
//                    .listStyle(.plain)
//                    .refreshable {
//                        await viewModel.fetchRecipes()
//                    }

                    // Search functionality
                    List(viewModel.filteredRecipes) { recipe in
                        RecipeRowView(recipe: recipe)
                    }
                    .listStyle(.plain)
                    .searchable(
                        text: $viewModel.searchText,
                        prompt: "Search Recipes"
                    )
                    .refreshable {
                        await viewModel.fetchRecipes()
                    }
                }
            }
            .navigationTitle("Discover")
        }
        .task {
            await viewModel.fetchRecipes()
        }
    }
}

#Preview {
    RecipeListView()
}
