import SwiftUI

struct PokemonCard: View {
    @Environment(PokedexStore.self) private var store
    let pokemon: Pokemon

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(pokemon.primaryType.color.gradient)

            PokeballView()
                .foregroundStyle(.white.opacity(0.18))
                .frame(width: 110, height: 110)
                .offset(x: 18, y: 18)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                .clipped()

            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 4) {
                    Text(pokemon.number)
                        .font(.caption.weight(.bold).monospacedDigit())
                        .opacity(0.8)
                    Spacer()
                    if store.isCaught(pokemon) {
                        Image(systemName: "checkmark.seal.fill").font(.caption)
                    }
                    if store.isFavorite(pokemon) {
                        Image(systemName: "heart.fill").font(.caption)
                    }
                }
                Text(pokemon.name)
                    .font(.headline)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                ForEach(pokemon.types) { type in
                    TypePill(type: type, style: .compact)
                }
            }
            .padding(12)

            PokemonArtwork(url: pokemon.artworkURL)
                .frame(width: 82, height: 82)
                .shadow(color: .black.opacity(0.2), radius: 4, y: 3)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                .padding(8)
        }
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .frame(height: 134)
        .foregroundStyle(.white)
        .shadow(color: pokemon.primaryType.color.opacity(0.35), radius: 6, y: 4)
        .contentShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .contextMenu {
            Button {
                store.toggleFavorite(pokemon)
            } label: {
                Label(store.isFavorite(pokemon) ? "Retirer des favoris" : "Ajouter aux favoris",
                      systemImage: store.isFavorite(pokemon) ? "heart.slash" : "heart")
            }
            Button {
                store.toggleCaught(pokemon)
            } label: {
                Label(store.isCaught(pokemon) ? "Marquer comme non capturé" : "Marquer comme capturé",
                      systemImage: store.isCaught(pokemon) ? "xmark.seal" : "checkmark.seal")
            }
        }
    }
}

struct PokemonGrid: View {
    let pokemon: [Pokemon]

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: 12)], spacing: 12) {
            ForEach(pokemon) { p in
                NavigationLink(value: p) {
                    PokemonCard(pokemon: p)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal)
    }
}
