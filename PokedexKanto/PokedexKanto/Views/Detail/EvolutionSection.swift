import SwiftUI

struct EvolutionSection: View {
    @Environment(PokedexStore.self) private var store
    let pokemon: Pokemon
    let onSelect: (Pokemon) -> Void

    var body: some View {
        let stages = store.evolutionStages(of: pokemon)
        VStack(alignment: .leading, spacing: 16) {
            if stages.count <= 1 {
                ContentUnavailableView("Pas d'évolution",
                                       systemImage: "arrow.triangle.branch",
                                       description: Text("\(pokemon.name) n'évolue pas parmi les Pokémon de Kanto, Johto et Hoenn."))
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(Array(stages.enumerated()), id: \.offset) { index, stage in
                            if index > 0 {
                                Image(systemName: "arrow.right")
                                    .font(.title3.bold())
                                    .foregroundStyle(.secondary)
                            }
                            VStack(spacing: 10) {
                                ForEach(stage) { member in
                                    node(for: member)
                                }
                            }
                        }
                    }
                    .padding(.vertical, 4)
                    .frame(minWidth: 0)
                }
                Text("Touche un Pokémon pour afficher sa fiche.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private func node(for member: Pokemon) -> some View {
        let isCurrent = member.id == pokemon.id
        return Button {
            onSelect(member)
        } label: {
            VStack(spacing: 4) {
                PokemonArtwork(url: member.artworkURL)
                    .frame(width: 80, height: 80)
                Text(member.name)
                    .font(.subheadline.bold())
                Text(member.number)
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
            .padding(10)
            .frame(width: 110)
            .background(member.primaryType.color.opacity(isCurrent ? 0.25 : 0.08),
                        in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(member.primaryType.color, lineWidth: isCurrent ? 2 : 0)
            }
        }
        .buttonStyle(.plain)
        .disabled(isCurrent)
    }
}
