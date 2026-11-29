//
//  RecipeViewModelTests.swift
//  RecipeExplorer
//
//  Created by Akhil Anand Sirra on 28/11/26.
//

// Unit testing
import XCTest
@testable import RecipeExplorer

final class RecipeViewModelTests: XCTestCase {

    @MainActor
    func testFetchRecipesSuccess() async {

        let json = """
        {
            "recipes": [
                {
                    "id": 1,
                    "name": "Pizza",
                    "image": "",
                    "rating": 4.5,
                    "cuisine": "Italian",
                    "prepTimeMinutes": 10,
                    "cookTimeMinutes": 20
                }
            ],
            "total": 1,
            "skip": 0,
            "limit": 30
        }
        """

        let service = MockNetworkService(
            data: Data(json.utf8)
        )

        let viewModel = RecipeViewModel(
            networkService: service
        )

        await viewModel.fetchRecipes()

        XCTAssertEqual(viewModel.recipes.count, 1)
        XCTAssertEqual(viewModel.recipes.first?.name, "Pizza")
        XCTAssertEqual(viewModel.recipes.first?.totalTime, 30)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }
}
