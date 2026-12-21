import SwiftUI

enum PokemonType: String, Codable, CaseIterable, Identifiable {
    case normal, fire, water, electric, grass, ice, fighting, poison, ground
    case flying, psychic, bug, rock, ghost, dragon, dark, steel, fairy

    var id: String { rawValue }

    var frenchName: String {
        switch self {
        case .normal: "Normal"
        case .fire: "Feu"
        case .water: "Eau"
        case .electric: "Électrik"
        case .grass: "Plante"
        case .ice: "Glace"
        case .fighting: "Combat"
        case .poison: "Poison"
        case .ground: "Sol"
        case .flying: "Vol"
        case .psychic: "Psy"
        case .bug: "Insecte"
        case .rock: "Roche"
        case .ghost: "Spectre"
        case .dragon: "Dragon"
        case .dark: "Ténèbres"
        case .steel: "Acier"
        case .fairy: "Fée"
        }
    }

    var color: Color {
        switch self {
        case .normal: Color(hex: 0xA8A77A)
        case .fire: Color(hex: 0xEE8130)
        case .water: Color(hex: 0x6390F0)
        case .electric: Color(hex: 0xE5B800)
        case .grass: Color(hex: 0x6DB843)
        case .ice: Color(hex: 0x5FC4C0)
        case .fighting: Color(hex: 0xC22E28)
        case .poison: Color(hex: 0xA33EA1)
        case .ground: Color(hex: 0xD2A94B)
        case .flying: Color(hex: 0x8F75E8)
        case .psychic: Color(hex: 0xF95587)
        case .bug: Color(hex: 0x98AA17)
        case .rock: Color(hex: 0xB6A136)
        case .ghost: Color(hex: 0x735797)
        case .dragon: Color(hex: 0x6F35FC)
        case .dark: Color(hex: 0x705746)
        case .steel: Color(hex: 0x9C9CB8)
        case .fairy: Color(hex: 0xD685AD)
        }
    }

    var symbol: String {
        switch self {
        case .normal: "circle.fill"
        case .fire: "flame.fill"
        case .water: "drop.fill"
        case .electric: "bolt.fill"
        case .grass: "leaf.fill"
        case .ice: "snowflake"
        case .fighting: "figure.boxing"
        case .poison: "testtube.2"
        case .ground: "mountain.2.fill"
        case .flying: "wind"
        case .psychic: "eye.fill"
        case .bug: "ant.fill"
        case .rock: "hexagon.fill"
        case .ghost: "theatermasks.fill"
        case .dragon: "tornado"
        case .dark: "moon.fill"
        case .steel: "shield.fill"
        case .fairy: "sparkles"
        }
    }
}

extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
