import Foundation
import SwiftUI
import UIKit

struct CachedRecipeImage: View {
    // Cache rows share images by URL. NSCache can evict images under memory pressure.
    private static let cache: NSCache<NSURL, UIImage> = {
        let cache = NSCache<NSURL, UIImage>()
        cache.countLimit = 50
        cache.totalCostLimit = 32 * 1024 * 1024
        return cache
    }()

    let url: URL?
    let contentMode: ContentMode

    @State private var image: UIImage?
    @State private var failed = false

    var body: some View {
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
            } else if failed {
                Image(systemName: "photo")
                    .foregroundStyle(.secondary)
            } else {
                ProgressView()
            }
        }
        .task(id: url) {
            await loadImage()
        }
    }

    private func loadImage() async {
        guard !Task.isCancelled else { return }

        image = nil
        failed = false

        guard let url else {
            failed = true
            return
        }

        // Reuse the downloaded image before making a network request.
        if let cachedImage = Self.cache.object(forKey: url as NSURL) {
            image = cachedImage
            return
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            try Task.checkCancellation()

            guard let response = response as? HTTPURLResponse,
                  (200..<300).contains(response.statusCode),
                  let downloadedImage = UIImage(data: data) else {
                failed = true
                return
            }

            let cost = downloadedImage.cgImage.map { $0.bytesPerRow * $0.height } ?? data.count
            Self.cache.setObject(downloadedImage, forKey: url as NSURL, cost: cost)
            image = downloadedImage
        } catch {
            // SwiftUI cancels the task when the view disappears or the URL changes.
            if !Task.isCancelled {
                failed = true
            }
        }
    }
}
