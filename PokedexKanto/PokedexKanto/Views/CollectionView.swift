import SwiftUI

struct CollectionView: View {
    @Environment(PokedexStore.self) private var store
    @State private var mode: Mode = .caught

    enum Mode: String, CaseIterable, Identifiable {
        case caught = "Capturés"
        case favorites = "Favoris"
        var id: Self { self }
    }

    private var list: [Pokemon] {
        let ids = mode == .caught ? store.caught : store.favorites
        return store.all.filter { ids.contains($0.id) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    progressCard
                    Picker("Afficher", selection: $mode) {
                        ForEach(Mode.allCases) { Text($0.rawValue).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    if list.isEmpty {
                        ContentUnavailableView(
                            mode == .caught ? "Aucun Pokémon capturé" : "Aucun favori",
                            systemImage: mode == .caught ? "checkmark.seal" : "heart",
                            description: Text("Ouvre la fiche d'un Pokémon et touche \(mode == .caught ? "le sceau" : "le cœur") pour l'ajouter ici. Tu peux aussi maintenir le doigt sur une carte.")
                        )
                    } else {
                        PokemonGrid(pokemon: list)
                    }
                }
                .padding(.vertical)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Ma collection")
            .navigationDestination(for: Pokemon.self) { PokemonDetailView(pokemon: $0) }
        }
    }

    private var progressCard: some View {
        let caught = store.caught.count
        let total = store.all.count
        let ratio = Double(caught) / Double(max(total, 1))
        return VStack(spacing: 16) {
            HStack(spacing: 20) {
                ZStack {
                    Circle().stroke(.red.opacity(0.15), lineWidth: 12)
                    Circle()
                        .trim(from: 0, to: ratio)
                        .stroke(.red.gradient, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                    Text("\(Int((ratio * 100).rounded())) %")
                        .font(.headline.monospacedDigit())
                }
                .frame(width: 90, height: 90)
                .animation(.spring, value: caught)

                VStack(alignment: .leading, spacing: 6) {
                    Text("\(caught) / \(total)")
                        .font(.title.bold().monospacedDigit())
                    Text("Pokémon capturés")
                        .foregroundStyle(.secondary)
                    if caught == total {
                        Label("Pokédex complet !", systemImage: "trophy.fill")
                            .foregroundStyle(.orange)
                            .font(.subheadline.bold())
                    }
                }
                Spacer()
            }

            ForEach(Region.allCases) { region in
                regionProgress(region)
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(.horizontal)
    }

    private func regionProgress(_ region: Region) -> some View {
        let count = store.caught.filter { region.numbers.contains($0) }.count
        let total = store.pokemon(in: region).count
        return VStack(alignment: .leading, spacing: 4) {
            HStack {
                Label(region.name, systemImage: region.symbol)
                    .font(.subheadline.bold())
                Spacer()
                Text("\(count) / \(total)")
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
            ProgressView(value: Double(count), total: Double(max(total, 1)))
                .tint(.red)
        }
    }
}
