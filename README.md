# RecipeExplorer

RecipeExplorer is a SwiftUI practice project for browsing recipes. The Discover screen uses the DummyJSON recipes API and shows each recipe’s photo, cuisine, rating, and combined prep and cook time.

## Preview

<img src="docs/screenshots/discover-dark.png" alt="Discover screen in dark mode showing recipes with photos, cuisines, ratings, and cooking times" width="300">

## Run locally

1. Clone the repository and open the Xcode project.

   ```sh
   git clone https://github.com/akhilanandsirra/RecipeExplorer-Practice.git
   cd RecipeExplorer-Practice
   open RecipeExplorer.xcodeproj
   ```

2. Select the **RecipeExplorer** scheme and an iPhone or iPad simulator running iOS 17.0 or later. The project’s minimum deployment target is iOS 17.0.
3. Press **⌘R** to run. The app needs an internet connection to load recipes and images. The project requires no API key.

## Features

- Browse recipes on the Discover screen and pull down to refresh.
- Tap a recipe to see its photo, cuisine, rating, and prep, cook, and total times. [RecipeDetailView.swift](RecipeExplorer/Views/RecipeDetailView.swift)
- See a loading indicator while the initial request runs, an empty state when no recipes are returned, and a Retry button if the initial load fails.
- Load recipe photos asynchronously and show a placeholder when an image fails to load.

## Feature practice

Use the segmented control on Discover to try Search, Sort, Cuisine, and Favorites independently with the same recipe data. The screenshots show standalone Xcode previews. [RecipeListView.swift](RecipeExplorer/Views/RecipeListView.swift)

| Feature | Implementation | Xcode preview |
| --- | --- | --- |
| Search | Uses `.searchable` and matches recipe names case-insensitively. [RecipeSearchView.swift](RecipeExplorer/Views/RecipeSearchView.swift) | <img src="docs/screenshots/search-dark.png" alt="Discover preview with the Search Recipes field" width="170"> |
| Sort | Uses a menu picker for default order, rating, name, and preparation time. [RecipeSortView.swift](RecipeExplorer/Views/RecipeSortView.swift) | <img src="docs/screenshots/sort-dark.png" alt="Discover preview with the Sort By toolbar button" width="170"> |
| Cuisine | Builds its picker options from the loaded recipes and filters by the selected cuisine. [RecipeCuisineFilterView.swift](RecipeExplorer/Views/RecipeCuisineFilterView.swift) | <img src="docs/screenshots/cuisine-dark.png" alt="Discover preview with the Cuisine toolbar button" width="170"> |

### Favorites

Choose **Favorites** and tap a recipe's heart to save or remove it. Turn on **Favorites only** to see saved recipes from the current recipe list. The view loads recipe IDs from `UserDefaults` and writes the updated array after every tap, so favorites survive app relaunches on the same device. [RecipeFavoritesView.swift](RecipeExplorer/Views/RecipeFavoritesView.swift)

### Study the view and view model

Start with each feature's `@State` property, follow the binding from the search field or picker, then read the computed property that supplies the list. The source comments identify the SwiftUI code and the state and list logic you could move into a view model if multiple screens needed them.

The shared view model owns fetching, the loaded recipes, and the loading and error states. The Discover view observes those values and passes the loaded recipes to the selected practice view. [RecipeViewModel.swift](RecipeExplorer/ViewModels/RecipeViewModel.swift) · [RecipeListView.swift](RecipeExplorer/Views/RecipeListView.swift)

## Unit tests

Press **⌘U** in Xcode to run the test suite.

`testFetchRecipesSuccess()` injects a JSON response through `MockNetworkService`. It verifies that fetching publishes one recipe with the expected name and total preparation and cooking time, finishes loading, and reports no error. [RecipeViewModelTests.swift](RecipeExplorerTests/RecipeViewModelTests.swift) · [MockNetworkService.swift](RecipeExplorer/Services/MockNetworkService.swift)

## Architecture

The app uses Model–View–ViewModel (MVVM). `RecipeExplorerApp` opens the Discover screen, and `RecipeListView` owns the view model and reacts to its published state.

| Layer | Responsibility |
| --- | --- |
| [Views](RecipeExplorer/Views) | `RecipeListView` renders screen state and triggers initial loading, retry, and refresh. `RecipeRowView` displays each recipe and loads its thumbnail with `AsyncImage`. |
| [View models](RecipeExplorer/ViewModels) | `RecipeViewModel` fetches recipes through an injected `NetworkServiceProtocol` and publishes the list, loading state, and errors. |
| [Services](RecipeExplorer/Services) | `NetworkService` uses `URLSession` to fetch data, checks the HTTP response, and decodes JSON. |
| [Models](RecipeExplorer/Models) | `RecipeResponse` represents the API response, and each `Recipe` represents one recipe and computes its total cook and prep time. |
