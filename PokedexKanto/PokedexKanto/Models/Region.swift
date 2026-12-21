import Foundation

enum Region: String, CaseIterable, Identifiable {
    case kanto, johto

    var id: Self { self }

    var name: String {
        switch self {
        case .kanto: "Kanto"
        case .johto: "Johto"
        }
    }

    var generation: String {
        switch self {
        case .kanto: "1re génération"
        case .johto: "2e génération"
        }
    }

    var numbers: ClosedRange<Int> {
        switch self {
        case .kanto: 1...151
        case .johto: 152...251
        }
    }

    var symbol: String {
        switch self {
        case .kanto: "1.circle.fill"
        case .johto: "2.circle.fill"
        }
    }
}

extension Pokemon {
    var region: Region { Region.allCases.first { $0.numbers.contains(id) } ?? .kanto }
}
