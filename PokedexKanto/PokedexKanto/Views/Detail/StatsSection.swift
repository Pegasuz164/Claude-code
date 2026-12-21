import SwiftUI

struct StatsSection: View {
    let pokemon: Pokemon
    @State private var animate = false

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            ForEach(pokemon.stats.all, id: \.label) { stat in
                HStack(spacing: 12) {
                    Text(stat.label)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .frame(width: 78, alignment: .leading)
                    Text("\(stat.value)")
                        .font(.subheadline.bold().monospacedDigit())
                        .frame(width: 34, alignment: .trailing)
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(Color(.tertiarySystemFill))
                            Capsule()
                                .fill(color(for: stat.value).gradient)
                                .frame(width: animate ? geo.size.width * min(Double(stat.value) / 180, 1) : 0)
                        }
                    }
                    .frame(height: 10)
                }
            }

            Divider()

            HStack {
                Text("Total").font(.headline)
                Spacer()
                Text("\(pokemon.stats.total)")
                    .font(.title3.bold().monospacedDigit())
                    .foregroundStyle(pokemon.primaryType.color)
            }

            Text("Les statistiques de base déterminent la force d'un Pokémon. Plus la barre est longue, meilleure est la statistique.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .onAppear {
            withAnimation(.spring(duration: 0.8).delay(0.1)) { animate = true }
        }
    }

    private func color(for value: Int) -> Color {
        switch value {
        case ..<50: .red
        case ..<70: .orange
        case ..<90: .yellow
        case ..<110: .green
        default: .teal
        }
    }
}
