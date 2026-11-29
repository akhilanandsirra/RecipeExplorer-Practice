//
//  RecipeListView.swift
//  RecipeExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//


import SwiftUI

struct RecipeListView: View {

    private enum Feature: String, CaseIterable {
        case search = "Search"
        case sort = "Sort"
        case cuisine = "Cuisine"
        case favorites = "Favorites"
        case pages = "Pages"
        case cache = "Cache"
    }

    @State private var feature: Feature = .search

    // The parent view owns the view model so each practice screen uses the same fetched data.
    @StateObject private var viewModel = RecipeViewModel(networkService: NetworkService())

    var body: some View {

        NavigationStack {

            Group {

                // Loading and error replace the screen only while the recipe list is empty.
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

                    VStack(spacing: 0) {
                        Picker("Practice feature", selection: $feature) {
                            ForEach(Feature.allCases, id: \.self) { feature in
                                Text(feature.rawValue).tag(feature)
                            }
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal)
                        .padding(.vertical, 8)

                        // Pass the recipe array into the selected feature view.
                        switch feature {
                        case .search:
                            RecipeSearchView(recipes: viewModel.recipes)
                        case .sort:
                            RecipeSortView(recipes: viewModel.recipes)
                        case .cuisine:
                            RecipeCuisineFilterView(recipes: viewModel.recipes)
                        case .favorites:
                            RecipeFavoritesView(recipes: viewModel.recipes)
                        case .pages:
                            RecipePaginationView()
                        case .cache:
                            RecipeCacheView(recipes: viewModel.recipes)
                        }
                    }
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
