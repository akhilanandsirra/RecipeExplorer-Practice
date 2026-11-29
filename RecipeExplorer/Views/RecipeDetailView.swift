import SwiftUI

struct RecipeDetailView: View {
    // The row passes the loaded model directly to the detail screen.
    let recipe: Recipe

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: recipe.image)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                    default:
                        Image(systemName: "photo")
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 240)
                .background(.quaternary)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .accessibilityHidden(true)

                Text(recipe.name)
                    .font(.title.bold())
                    .accessibilityAddTraits(.isHeader)

                LabeledContent("Cuisine", value: recipe.cuisine)
                LabeledContent("Rating", value: recipe.rating.formatted())
                LabeledContent("Prep time", value: "\(recipe.prepTimeMinutes) min")
                LabeledContent("Cook time", value: "\(recipe.cookTimeMinutes) min")
                LabeledContent("Total time", value: "\(recipe.totalTime) min")
            }
            .padding()
        }
        .navigationTitle("Recipe Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RecipeDetailView(recipe: .mock)
    }
}
