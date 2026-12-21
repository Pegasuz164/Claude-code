import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            PokedexView()
                .tabItem { Label("Pokédex", systemImage: "book.closed.fill") }
            QuizView()
                .tabItem { Label("Quiz", systemImage: "questionmark.circle.fill") }
            CollectionView()
                .tabItem { Label("Collection", systemImage: "checkmark.seal.fill") }
        }
    }
}

#Preview {
    ContentView()
        .environment(PokedexStore())
}
