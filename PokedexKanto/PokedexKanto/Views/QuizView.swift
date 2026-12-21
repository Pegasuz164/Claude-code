import SwiftUI

/// Mini-jeu « Qui est ce Pokémon ? » : devine le Pokémon à partir de sa silhouette.
struct QuizView: View {
    @Environment(PokedexStore.self) private var store
    @AppStorage("quizBestStreak") private var bestStreak = 0
    @AppStorage("quizRegion") private var regionID = "all"

    @State private var answer: Pokemon?
    @State private var choices: [Pokemon] = []
    @State private var picked: Pokemon?
    @State private var streak = 0
    @State private var score = 0
    @State private var played = 0

    private var revealed: Bool { picked != nil }
    private var region: Region? { Region(rawValue: regionID) }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    HStack {
                        counter("Série", "\(streak)", "flame.fill", .orange)
                        counter("Record", "\(bestStreak)", "trophy.fill", .yellow)
                        counter("Score", "\(score)/\(played)", "star.fill", .blue)
                    }

                    ZStack {
                        Circle()
                            .fill((revealed ? answer?.primaryType.color ?? .blue : .blue).gradient.opacity(0.25))
                        PokeballView()
                            .foregroundStyle(.white.opacity(0.5))
                            .padding(20)
                        if let answer {
                            PokemonArtwork(url: answer.artworkURL)
                                .brightness(revealed ? 0 : -1)
                                .padding(28)
                                .scaleEffect(revealed ? 1.05 : 1)
                        }
                    }
                    .frame(width: 280, height: 280)
                    .animation(.spring(duration: 0.5), value: revealed)

                    Text(message)
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                        .contentTransition(.opacity)
                        .animation(.default, value: picked)

                    VStack(spacing: 10) {
                        ForEach(choices) { choice in
                            Button {
                                choose(choice)
                            } label: {
                                Text(choice.name)
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 6)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(tint(for: choice))
                        }
                    }

                    if revealed {
                        HStack {
                            if let answer {
                                NavigationLink(value: answer) {
                                    Label("Voir la fiche", systemImage: "book")
                                        .frame(maxWidth: .infinity)
                                }
                                .buttonStyle(.bordered)
                            }
                            Button {
                                withAnimation { newRound() }
                            } label: {
                                Label("Suivant", systemImage: "arrow.right")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.red)
                        }
                        .controlSize(.large)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
                .padding()
            }
            .navigationTitle("Qui est-ce ?")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Picker("Région", selection: $regionID) {
                            Text("Toutes les régions").tag("all")
                            ForEach(Region.allCases) { Text("\($0.name) (gén. \($0.generationNumber))").tag($0.rawValue) }
                        }
                    } label: {
                        Label(region?.name ?? "Toutes", systemImage: "map")
                    }
                }
            }
            .onChange(of: regionID) {
                withAnimation { newRound() }
            }
            .navigationDestination(for: Pokemon.self) { PokemonDetailView(pokemon: $0) }
            .onAppear { if answer == nil { newRound() } }
            .sensoryFeedback(trigger: picked) { _, newValue in
                guard let newValue else { return nil }
                return newValue == answer ? .success : .error
            }
        }
    }

    private var message: String {
        guard let answer, let picked else { return "Qui est ce Pokémon ?" }
        return picked == answer ? "Bravo ! C'est \(answer.name) !" : "Raté… C'était \(answer.name) !"
    }

    private func counter(_ title: String, _ value: String, _ symbol: String, _ color: Color) -> some View {
        VStack(spacing: 4) {
            Image(systemName: symbol).foregroundStyle(color)
            Text(value).font(.headline.monospacedDigit())
            Text(title).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private func tint(for choice: Pokemon) -> Color {
        guard revealed else { return .indigo }
        if choice == answer { return .green }
        if choice == picked { return .red }
        return .gray
    }

    private func choose(_ choice: Pokemon) {
        guard !revealed else { return }
        picked = choice
        played += 1
        if choice == answer {
            score += 1
            streak += 1
            bestStreak = max(bestStreak, streak)
        } else {
            streak = 0
        }
    }

    private func newRound() {
        let pool = store.pokemon(in: region).shuffled()
        guard let first = pool.first else { return }
        answer = first
        choices = Array(pool.prefix(4)).shuffled()
        picked = nil
    }
}
