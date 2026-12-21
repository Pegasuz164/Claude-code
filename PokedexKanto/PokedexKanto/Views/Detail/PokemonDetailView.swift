import SwiftUI

struct PokemonDetailView: View {
    @Environment(PokedexStore.self) private var store

    @State private var pokemon: Pokemon
    @State private var section: DetailSection = .about
    @State private var showShiny = false
    @State private var bounce = 0
    @State private var narrator = Narrator()

    enum DetailSection: String, CaseIterable, Identifiable {
        case about = "Infos"
        case stats = "Stats"
        case evolution = "Évolutions"
        case matchups = "Faiblesses"
        var id: Self { self }
    }

    init(pokemon: Pokemon) {
        _pokemon = State(initialValue: pokemon)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                header
                content
            }
        }
        .background {
            Rectangle()
                .fill(pokemon.primaryType.color.gradient)
                .ignoresSafeArea()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.hidden, for: .navigationBar)
        .toolbar { toolbar }
        .sensoryFeedback(.selection, trigger: pokemon.id)
        .sensoryFeedback(.impact, trigger: bounce)
        .onDisappear { narrator.stop() }
    }

    // MARK: En-tête

    private var header: some View {
        VStack(spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(pokemon.name)
                        .font(.largeTitle.bold())
                    Text(pokemon.category)
                        .font(.subheadline)
                        .opacity(0.85)
                }
                Spacer()
                Text(pokemon.number)
                    .font(.title2.bold().monospacedDigit())
                    .opacity(0.8)
            }

            HStack {
                ForEach(pokemon.types) { TypePill(type: $0, style: .onColor) }
                Spacer()
                if pokemon.isLegendary || pokemon.isMythical {
                    Label(pokemon.isMythical ? "Fabuleux" : "Légendaire", systemImage: "crown.fill")
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(.yellow.opacity(0.35), in: Capsule())
                }
            }

            HStack {
                navigationButton(offset: -1, symbol: "chevron.left")
                ZStack {
                    PokeballView()
                        .foregroundStyle(.white.opacity(0.2))
                    PokemonArtwork(url: showShiny ? pokemon.shinyArtworkURL : pokemon.artworkURL)
                        .padding(10)
                        .shadow(color: .black.opacity(0.25), radius: 10, y: 8)
                        .phaseAnimator([1.0, 1.18, 0.95, 1.0], trigger: bounce) { content, scale in
                            content.scaleEffect(scale)
                        } animation: { _ in .spring(duration: 0.2) }
                        .id(pokemon.id)
                        .transition(.asymmetric(insertion: .scale.combined(with: .opacity), removal: .opacity))
                }
                .frame(maxWidth: 260, maxHeight: 260)
                .contentShape(Rectangle())
                .onTapGesture { bounce += 1 }
                .gesture(
                    DragGesture(minimumDistance: 30)
                        .onEnded { value in
                            if value.translation.width < -60 { go(by: 1) }
                            if value.translation.width > 60 { go(by: -1) }
                        }
                )
                navigationButton(offset: 1, symbol: "chevron.right")
            }

            Button {
                withAnimation(.spring) { showShiny.toggle() }
            } label: {
                Label(showShiny ? "Version normale" : "Version chromatique", systemImage: "sparkles")
                    .font(.subheadline.bold())
            }
            .buttonStyle(.bordered)
            .tint(.white)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 20)
        .padding(.bottom, 28)
    }

    private func navigationButton(offset: Int, symbol: String) -> some View {
        let target = store.pokemon(id: pokemon.id + offset)
        return Button {
            go(by: offset)
        } label: {
            Image(systemName: symbol)
                .font(.title2.bold())
                .frame(width: 36, height: 60)
        }
        .disabled(target == nil)
        .opacity(target == nil ? 0.3 : 0.9)
        .accessibilityLabel(target.map { "Aller à \($0.name)" } ?? "")
    }

    private func go(by offset: Int) {
        guard let target = store.pokemon(id: pokemon.id + offset) else { return }
        select(target)
    }

    private func select(_ target: Pokemon) {
        narrator.stop()
        withAnimation(.snappy) {
            pokemon = target
            showShiny = false
        }
    }

    // MARK: Contenu

    private var content: some View {
        VStack(alignment: .leading, spacing: 20) {
            Picker("Section", selection: $section) {
                ForEach(DetailSection.allCases) { Text($0.rawValue).tag($0) }
            }
            .pickerStyle(.segmented)

            Group {
                switch section {
                case .about:
                    AboutSection(pokemon: pokemon, narrator: narrator)
                case .stats:
                    StatsSection(pokemon: pokemon)
                case .evolution:
                    EvolutionSection(pokemon: pokemon, onSelect: select)
                case .matchups:
                    MatchupSection(pokemon: pokemon)
                }
            }
            .id("\(section.rawValue)-\(pokemon.id)")
            .transition(.opacity)
        }
        .padding(20)
        .padding(.bottom, 40)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(alignment: .top) {
            // Le fond blanc déborde vers le bas pour couvrir l'écran même si le contenu est court.
            UnevenRoundedRectangle(topLeadingRadius: 32, topTrailingRadius: 32, style: .continuous)
                .fill(Color(.systemBackground))
                .frame(height: 3000)
        }
        .animation(.easeInOut(duration: 0.2), value: section)
    }

    // MARK: Barre d'outils

    @ToolbarContentBuilder
    private var toolbar: some ToolbarContent {
        ToolbarItemGroup(placement: .topBarTrailing) {
            Button {
                store.toggleCaught(pokemon)
            } label: {
                Image(systemName: store.isCaught(pokemon) ? "checkmark.seal.fill" : "checkmark.seal")
                    .contentTransition(.symbolEffect(.replace))
            }
            .accessibilityLabel(store.isCaught(pokemon) ? "Capturé" : "Marquer comme capturé")
            .sensoryFeedback(.success, trigger: store.isCaught(pokemon))

            Button {
                store.toggleFavorite(pokemon)
            } label: {
                Image(systemName: store.isFavorite(pokemon) ? "heart.fill" : "heart")
                    .contentTransition(.symbolEffect(.replace))
            }
            .accessibilityLabel(store.isFavorite(pokemon) ? "Retirer des favoris" : "Ajouter aux favoris")
        }
    }
}
