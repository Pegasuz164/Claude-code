import Foundation

struct Pokemon: Identifiable, Codable, Hashable {
    let id: Int
    let name: String
    let englishName: String
    let category: String
    let types: [PokemonType]
    /// Taille en mètres.
    let height: Double
    /// Poids en kilogrammes.
    let weight: Double
    let stats: Stats
    let abilities: [Ability]
    let description: String
    let evolvesFrom: Int?
    let evolutionChain: Int
    let captureRate: Int
    let isLegendary: Bool
    let isMythical: Bool

    struct Stats: Codable, Hashable {
        let hp: Int
        let attack: Int
        let defense: Int
        let specialAttack: Int
        let specialDefense: Int
        let speed: Int

        var total: Int { hp + attack + defense + specialAttack + specialDefense + speed }

        var all: [(label: String, value: Int)] {
            [("PV", hp), ("Attaque", attack), ("Défense", defense),
             ("Atq. Spé.", specialAttack), ("Déf. Spé.", specialDefense), ("Vitesse", speed)]
        }
    }

    struct Ability: Codable, Hashable {
        let name: String
        let isHidden: Bool
    }

    var number: String { String(format: "#%03d", id) }
    var primaryType: PokemonType { types.first ?? .normal }

    private static let spritesBase = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork"

    var artworkURL: URL { URL(string: "\(Self.spritesBase)/\(id).png")! }
    var shinyArtworkURL: URL { URL(string: "\(Self.spritesBase)/shiny/\(id).png")! }

    var formattedHeight: String { (height).formatted(.number.precision(.fractionLength(1))) + " m" }
    var formattedWeight: String { (weight).formatted(.number.precision(.fractionLength(1))) + " kg" }
}
