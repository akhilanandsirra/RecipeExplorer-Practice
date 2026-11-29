//
//  RecipeViewModel.swift
//  RecipeExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//


import Foundation
import Combine

@MainActor
final class RecipeViewModel: ObservableObject {

    // Shared screen state. The views observe these values, and fetchRecipes updates them.
    @Published private(set) var recipes: [Recipe] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    // The view model coordinates fetching. The injected service handles the request and decoding.
    private let networkService: NetworkServiceProtocol

    private let endPoint = "https://dummyjson.com/recipes"

    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }

    func fetchRecipes() async {

        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            let response = try await networkService.getData(for: RecipeResponse.self,endPoint: endPoint)

            try Task.checkCancellation()

            recipes = response.recipes

        } catch {
            guard !Task.isCancelled else { return }

            errorMessage = error.localizedDescription
        }
    }
}
