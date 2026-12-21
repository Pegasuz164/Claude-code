import SwiftUI

@main
struct PokedexKantoApp: App {
    @State private var store = PokedexStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
