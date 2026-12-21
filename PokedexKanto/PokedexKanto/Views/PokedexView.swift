import SwiftUI

struct PokedexView: View {
    @Environment(PokedexStore.self) private var store

    @State private var searchText = ""
    @State private var selectedType: PokemonType?
    @State private var region: Region?
    @State private var sort: Sort = .number
    @State private var onlyFavorites = false
    @State private var onlyMissing = false

    enum Sort: String, CaseIterable, Identifiable {
        case number = "Numéro"
        case name = "Nom"
        case total = "Puissance totale"
        case weight = "Poids"
        case height = "Taille"
        var id: Self { self }
    }

    private var results: [Pokemon] {
        var list = store.pokemon(in: region)
        if let selectedType {
            list = list.filter { $0.types.contains(selectedType) }
        }
        if onlyFavorites {
            list = list.filter(store.isFavorite)
        }
        if onlyMissing {
            list = list.filter { !store.isCaught($0) }
        }
        let query = searchText.trimmingCharacters(in: .whitespaces)
        if !query.isEmpty {
            if let number = Int(query.replacingOccurrences(of: "#", with: "")) {
                list = list.filter { $0.id == number }
            } else {
                list = list.filter {
                    $0.name.localizedStandardContains(query) || $0.englishName.localizedStandardContains(query)
                }
            }
        }
        switch sort {
        case .number: break
        case .name: list.sort { $0.name.localizedCompare($1.name) == .orderedAscending }
        case .total: list.sort { $0.stats.total > $1.stats.total }
        case .weight: list.sort { $0.weight > $1.weight }
        case .height: list.sort { $0.height > $1.height }
        }
        return list
    }

    var body: some View {
        let results = results
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    Picker("Région", selection: $region.animation(.snappy)) {
                        Text("Toutes").tag(Region?.none)
                        ForEach(Region.allCases) { Text($0.name).tag(Optional($0)) }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    TypeFilterBar(selection: $selectedType)

                    if results.isEmpty {
                        ContentUnavailableView("Aucun Pokémon trouvé",
                                               systemImage: "magnifyingglass",
                                               description: Text("Essaie un autre nom, numéro ou filtre."))
                            .padding(.top, 40)
                    } else {
                        Text("\(results.count) Pokémon")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                        PokemonGrid(pokemon: results)
                    }
                }
                .padding(.bottom)
                .animation(.snappy, value: results)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle(region.map { "Pokédex de \($0.name)" } ?? "Pokédex")
            .searchable(text: $searchText, prompt: "Nom ou numéro (ex : Pikachu, 25)")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Picker("Trier par", selection: $sort) {
                            ForEach(Sort.allCases) { Text($0.rawValue).tag($0) }
                        }
                        Divider()
                        Toggle("Favoris uniquement", systemImage: "heart", isOn: $onlyFavorites)
                        Toggle("Non capturés uniquement", systemImage: "seal", isOn: $onlyMissing)
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                    }
                }
                ToolbarItem(placement: .topBarLeading) {
                    if let random = store.pokemon(in: region).randomElement() {
                        NavigationLink(value: random) {
                            Image(systemName: "dice")
                        }
                        .accessibilityLabel("Pokémon au hasard")
                    }
                }
            }
            .navigationDestination(for: Pokemon.self) { pokemon in
                PokemonDetailView(pokemon: pokemon)
            }
        }
    }
}
