import Foundation

/// Les régions du Pokédex national, dans l'ordre des générations.
enum Region: String, CaseIterable, Identifiable {
    case kanto, johto, hoenn, sinnoh, unova, kalos, alola, galar, hisui, paldea

    var id: Self { self }

    var name: String {
        switch self {
        case .kanto: "Kanto"
        case .johto: "Johto"
        case .hoenn: "Hoenn"
        case .sinnoh: "Sinnoh"
        case .unova: "Unys"
        case .kalos: "Kalos"
        case .alola: "Alola"
        case .galar: "Galar"
        case .hisui: "Hisui"
        case .paldea: "Paldea"
        }
    }

    var generationNumber: Int {
        switch self {
        case .kanto: 1
        case .johto: 2
        case .hoenn: 3
        case .sinnoh: 4
        case .unova: 5
        case .kalos: 6
        case .alola: 7
        case .galar, .hisui: 8
        case .paldea: 9
        }
    }

    var generation: String {
        generationNumber == 1 ? "1re génération" : "\(generationNumber)e génération"
    }

    var numbers: ClosedRange<Int> {
        switch self {
        case .kanto: 1...151
        case .johto: 152...251
        case .hoenn: 252...386
        case .sinnoh: 387...493
        case .unova: 494...649
        case .kalos: 650...721
        case .alola: 722...809
        case .galar: 810...898
        case .hisui: 899...905
        case .paldea: 906...1025
        }
    }

    var symbol: String { "\(generationNumber).circle.fill" }
}

extension Pokemon {
    var region: Region { Region.allCases.first { $0.numbers.contains(id) } ?? .kanto }
}
