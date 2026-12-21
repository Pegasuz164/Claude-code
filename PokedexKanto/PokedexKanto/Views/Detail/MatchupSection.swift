import SwiftUI

struct MatchupSection: View {
    let pokemon: Pokemon

    private let groups: [(title: String, multiplier: Double, symbol: String, color: Color)] = [
        ("Très faible", 4, "exclamationmark.2", .red),
        ("Faible", 2, "exclamationmark", .orange),
        ("Résistant", 0.5, "shield.lefthalf.filled", .green),
        ("Très résistant", 0.25, "shield.fill", .teal),
        ("Immunisé", 0, "nosign", .gray),
    ]

    var body: some View {
        let matchups = TypeChart.defensiveMatchups(for: pokemon)
        VStack(alignment: .leading, spacing: 18) {
            Text("Dégâts subis par \(pokemon.name) selon le type de l'attaque.")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            ForEach(groups, id: \.multiplier) { group in
                let types = matchups.filter { $0.multiplier == group.multiplier }.map(\.type)
                if !types.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Label(group.title, systemImage: group.symbol)
                                .font(.headline)
                                .foregroundStyle(group.color)
                            Spacer()
                            Text(label(for: group.multiplier))
                                .font(.subheadline.bold().monospacedDigit())
                                .padding(.horizontal, 8)
                                .padding(.vertical, 3)
                                .background(group.color.opacity(0.15), in: Capsule())
                                .foregroundStyle(group.color)
                        }
                        FlowLayout {
                            ForEach(types) { TypePill(type: $0) }
                        }
                    }
                }
            }
        }
    }

    private func label(for multiplier: Double) -> String {
        switch multiplier {
        case 0.5: "×½"
        case 0.25: "×¼"
        default: "×\(Int(multiplier))"
        }
    }
}
