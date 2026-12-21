import Foundation

enum Region: String, CaseIterable, Identifiable {
    case kanto, johto, hoenn

    var id: Self { self }

    var name: String {
        switch self {
        case .kanto: "Kanto"
        case .johto: "Johto"
        case .hoenn: "Hoenn"
        }
    }

    var generation: String {
        switch self {
        case .kanto: "1re génération"
        case .johto: "2e génération"
        case .hoenn: "3e génération"
        }
    }

    var numbers: ClosedRange<Int> {
        switch self {
        case .kanto: 1...151
        case .johto: 152...251
        case .hoenn: 252...386
        }
    }

    var symbol: String {
        switch self {
        case .kanto: "1.circle.fill"
        case .johto: "2.circle.fill"
        case .hoenn: "3.circle.fill"
        }
    }
}

extension Pokemon {
    var region: Region { Region.allCases.first { $0.numbers.contains(id) } ?? .kanto }
}
