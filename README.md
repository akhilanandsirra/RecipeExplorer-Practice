# RecipeExplorer Practice

RecipeExplorer is a SwiftUI practice project for browsing recipes. The Discover screen uses the DummyJSON recipes API and shows each recipe’s photo, cuisine, rating, and combined prep and cook time.

## Screenshots

| Discover | Recipe Details |
| --- | --- |
| <img src="docs/screenshots/discover-dark.png" alt="Discover showing loaded recipe photos and the six practice modes" width="240"> | <img src="docs/screenshots/detail-dark.png" alt="Recipe Details showing a loaded pizza photo, cuisine, rating, and cooking times" width="240"> |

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

Use the segmented control on Discover to try each feature independently with the same recipe data. The screenshots show the app running on an iPhone 15 Pro Max simulator after the photos loaded. [RecipeListView.swift](RecipeExplorer/Views/RecipeListView.swift)

| Feature | Implementation | Screenshot |
| --- | --- | --- |
| Search | Uses `.searchable` and matches recipe names case-insensitively. [RecipeSearchView.swift](RecipeExplorer/Views/RecipeSearchView.swift) | <img src="docs/screenshots/search-dark.png" alt="Search results for pizza with the recipe photo loaded" width="240"> |
| Sort | Uses a menu picker for default order, rating, name, and preparation time. [RecipeSortView.swift](RecipeExplorer/Views/RecipeSortView.swift) | <img src="docs/screenshots/sort-dark.png" alt="Sort mode showing recipes in alphabetical order and the Sort By button" width="240"> |
| Cuisine | Builds its picker options from the loaded recipes and filters by the selected cuisine. [RecipeCuisineFilterView.swift](RecipeExplorer/Views/RecipeCuisineFilterView.swift) | <img src="docs/screenshots/cuisine-dark.png" alt="Cuisine mode filtered to Italian recipes with photos" width="240"> |
| Favorites | Tap a recipe’s heart to save or remove it. Turn on **Favorites only** to show saved recipes. Recipe IDs are stored in `UserDefaults` under `favoriteRecipeIDs` and restored after relaunch. [RecipeFavoritesView.swift](RecipeExplorer/Views/RecipeFavoritesView.swift) | <img src="docs/screenshots/favorites-dark.png" alt="Favorites mode with saved hearts and the Favorites only toggle" width="240"> |
| Pagination | Select **Pages** to load the first 10 recipes. Scroll to the bottom and tap **Load More** to append the next batch. If a request fails, **Retry** requests the same page and keeps the recipes already loaded. [RecipePaginationView.swift](RecipeExplorer/Views/RecipePaginationView.swift) · [RecipePaginationViewModel.swift](RecipeExplorer/ViewModels/RecipePaginationViewModel.swift) | <img src="docs/screenshots/pagination-dark.png" alt="Bottom of the first recipe page with loaded photos and the Load More button" width="240"> |
| Image caching | Select **Cache** on Discover and scroll down, then back up. This mode uses a dedicated row that checks an in-memory `NSCache` for the thumbnail URL before downloading. It saves successful downloads for reuse during the app session. [RecipeCacheView.swift](RecipeExplorer/Views/RecipeCacheView.swift) · [CachedRecipeRowView.swift](RecipeExplorer/Views/CachedRecipeRowView.swift) · [CachedRecipeImage.swift](RecipeExplorer/Views/CachedRecipeImage.swift) | <img src="docs/screenshots/cache-dark.png" alt="Cache mode with loaded recipe thumbnails" width="240"> |

### Study the view and view model

Start with each feature's `@State` property, follow the binding from the search field or picker, then read the computed property that supplies the list. The source comments identify the SwiftUI code and the state and list logic you could move into a view model if multiple screens needed them.

The shared view model owns fetching, the loaded recipes, and the loading and error states. The Discover view observes those values and passes the loaded recipes to the selected practice view. [RecipeViewModel.swift](RecipeExplorer/ViewModels/RecipeViewModel.swift) · [RecipeListView.swift](RecipeExplorer/Views/RecipeListView.swift)

The pagination view model owns the next offset and the loading and retry state. It uses `limit` and `skip` to request each batch, then compares the next offset with the response’s `total` to decide when to stop. [DummyJSON pagination docs](https://dummyjson.com/docs/recipes)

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
