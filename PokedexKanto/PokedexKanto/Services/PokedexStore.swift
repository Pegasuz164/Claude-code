import Foundation
import Observation

@Observable
final class PokedexStore {
    let all: [Pokemon]
    private(set) var favorites: Set<Int>
    private(set) var caught: Set<Int>

    @ObservationIgnored private let byID: [Int: Pokemon]
    @ObservationIgnored private let defaults = UserDefaults.standard

    init() {
        guard let url = Bundle.main.url(forResource: "pokemon", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([Pokemon].self, from: data) else {
            fatalError("Impossible de charger pokemon.json")
        }
        all = decoded.sorted { $0.id < $1.id }
        byID = Dictionary(uniqueKeysWithValues: decoded.map { ($0.id, $0) })
        favorites = Set(UserDefaults.standard.array(forKey: "favorites") as? [Int] ?? [])
        caught = Set(UserDefaults.standard.array(forKey: "caught") as? [Int] ?? [])
    }

    func pokemon(id: Int) -> Pokemon? { byID[id] }

    func pokemon(in region: Region?) -> [Pokemon] {
        guard let region else { return all }
        return all.filter { $0.region == region }
    }

    // MARK: Favoris & captures

    func isFavorite(_ pokemon: Pokemon) -> Bool { favorites.contains(pokemon.id) }
    func isCaught(_ pokemon: Pokemon) -> Bool { caught.contains(pokemon.id) }

    func toggleFavorite(_ pokemon: Pokemon) {
        if favorites.remove(pokemon.id) == nil { favorites.insert(pokemon.id) }
        defaults.set(Array(favorites), forKey: "favorites")
    }

    func toggleCaught(_ pokemon: Pokemon) {
        if caught.remove(pokemon.id) == nil { caught.insert(pokemon.id) }
        defaults.set(Array(caught), forKey: "caught")
    }

    // MARK: Évolutions

    /// Les stades d'évolution de la famille du Pokémon (limités aux Pokémon présents dans l'app).
    /// Exemple : [[Évoli], [Aquali, Voltali, Pyroli]].
    func evolutionStages(of pokemon: Pokemon) -> [[Pokemon]] {
        let family = all.filter { $0.evolutionChain == pokemon.evolutionChain }
        let ids = Set(family.map(\.id))

        func parent(of member: Pokemon) -> Int? {
            guard let from = member.evolvesFrom, ids.contains(from) else { return nil }
            return from
        }

        var stages: [[Pokemon]] = []
        var current = family.filter { parent(of: $0) == nil }
        while !current.isEmpty {
            stages.append(current)
            let currentIDs = Set(current.map(\.id))
            current = family.filter { member in
                guard let p = parent(of: member) else { return false }
                return currentIDs.contains(p)
            }
        }
        return stages
    }
}
