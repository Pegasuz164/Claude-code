import SwiftUI

struct PokemonArtwork: View {
    let url: URL

    @State private var loaded: (url: URL, image: UIImage)?
    @State private var failedURL: URL?

    var body: some View {
        let image = (loaded?.url == url ? loaded?.image : nil) ?? ImageLoader.shared.cachedImage(for: url)
        ZStack {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
            } else if failedURL == url {
                Image(systemName: "wifi.slash")
                    .font(.title2)
                    .foregroundStyle(.secondary)
            } else {
                ProgressView()
            }
        }
        .task(id: url) {
            if let cached = ImageLoader.shared.cachedImage(for: url) {
                loaded = (url, cached)
                return
            }
            do {
                let image = try await ImageLoader.shared.image(for: url)
                loaded = (url, image)
            } catch {
                if !Task.isCancelled { failedURL = url }
            }
        }
    }
}
