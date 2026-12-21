import SwiftUI

struct AboutSection: View {
    let pokemon: Pokemon
    let narrator: Narrator

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack(alignment: .top, spacing: 12) {
                Text(pokemon.description)
                    .font(.body)
                    .italic()
                    .frame(maxWidth: .infinity, alignment: .leading)
                Button {
                    if narrator.isSpeaking {
                        narrator.stop()
                    } else {
                        narrator.speak("\(pokemon.name). \(pokemon.category). \(pokemon.description)")
                    }
                } label: {
                    Image(systemName: narrator.isSpeaking ? "stop.circle.fill" : "speaker.wave.2.circle.fill")
                        .font(.largeTitle)
                        .symbolEffect(.variableColor.iterative, isActive: narrator.isSpeaking)
                        .foregroundStyle(pokemon.primaryType.color)
                }
                .accessibilityLabel(narrator.isSpeaking ? "Arrêter la lecture" : "Lire la description")
            }
            .padding()
            .background(pokemon.primaryType.color.opacity(0.1), in: RoundedRectangle(cornerRadius: 16, style: .continuous))

            Grid(horizontalSpacing: 12, verticalSpacing: 12) {
                GridRow {
                    infoTile("Taille", pokemon.formattedHeight, "ruler")
                    infoTile("Poids", pokemon.formattedWeight, "scalemass")
                }
                GridRow {
                    infoTile("Nom anglais", pokemon.englishName, "globe.europe.africa")
                    infoTile("Taux de capture", "\(pokemon.captureRate) / 255", "circle.circle")
                }
                GridRow {
                    infoTile("Région", pokemon.region.name, "map")
                    infoTile("Génération", pokemon.region.generation, pokemon.region.symbol)
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                Text("Talents").font(.headline)
                FlowLayout {
                    ForEach(pokemon.abilities, id: \.self) { ability in
                        HStack(spacing: 6) {
                            Text(ability.name)
                            if ability.isHidden {
                                Text("caché")
                                    .font(.caption2.bold())
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(.secondary.opacity(0.2), in: Capsule())
                            }
                        }
                        .font(.subheadline.weight(.medium))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(.secondarySystemBackground), in: Capsule())
                    }
                }
            }
        }
    }

    private func infoTile(_ title: String, _ value: String, _ symbol: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Label(title, systemImage: symbol)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
