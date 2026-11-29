import Combine
import Foundation

@MainActor
final class RecipePaginationViewModel: ObservableObject {
    @Published private(set) var recipes: [Recipe] = []
    @Published private(set) var isLoading = false
    @Published private(set) var hasMore = true
    @Published private(set) var errorMessage: String?

    private let networkService: NetworkServiceProtocol
    private let pageSize = 10
    private var nextOffset = 0

    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }

    func loadNextPage() async {
        // Ignore extra taps during a request and stop once all pages are loaded.
        guard hasMore, !isLoading else { return }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        // limit sets the batch size. skip tells the API how many recipes to pass over.
        let endpoint = "https://dummyjson.com/recipes?limit=\(pageSize)&skip=\(nextOffset)"

        do {
            let page = try await networkService.getData(for: RecipeResponse.self, endPoint: endpoint)
            try Task.checkCancellation()

            recipes.append(contentsOf: page.recipes)
            // Advance by the number actually returned. An empty page also ends pagination.
            nextOffset = page.skip + page.recipes.count
            hasMore = !page.recipes.isEmpty && nextOffset < page.total
        } catch {
            guard !Task.isCancelled else { return }
            // Keep the loaded recipes and offset so Retry requests the same page.
            errorMessage = error.localizedDescription
        }
    }
}
