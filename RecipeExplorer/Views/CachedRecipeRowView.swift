import SwiftUI

struct CachedRecipeRowView: View {

    let recipe: Recipe

    var body: some View {
        // Use the same detail destination wherever this shared row appears.
        NavigationLink {
            RecipeDetailView(recipe: recipe)
        } label: {
            rowContent
        }
    }

    private var rowContent: some View {
        HStack(spacing: 12) {

            CachedRecipeImage(url: URL(string: recipe.image), contentMode: .fill)
                .frame(width: 100, height: 100)
                .background(Color.gray.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 8) {

                Text(recipe.name)
                    .font(.headline)

                Text(recipe.cuisine)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 6) {

                    Image(systemName: "star.fill")
                        .foregroundStyle(.orange)

                    Text(recipe.rating.formatted())

                    Text("|")

                    Text("\(recipe.totalTime) min")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        List {
            CachedRecipeRowView(recipe: .mock)
        }
    }
}
