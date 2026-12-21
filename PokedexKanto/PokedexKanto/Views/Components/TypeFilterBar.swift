import SwiftUI

struct TypeFilterBar: View {
    @Binding var selection: PokemonType?

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chip(title: "Tous", symbol: "square.grid.2x2.fill", color: .gray, isSelected: selection == nil) {
                    selection = nil
                }
                ForEach(PokemonType.allCases) { type in
                    chip(title: type.frenchName, symbol: type.symbol, color: type.color, isSelected: selection == type) {
                        selection = selection == type ? nil : type
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 4)
        }
        .sensoryFeedback(.selection, trigger: selection)
    }

    private func chip(title: String, symbol: String, color: Color, isSelected: Bool,
                      action: @escaping () -> Void) -> some View {
        Button {
            withAnimation(.snappy) { action() }
        } label: {
            Label(title, systemImage: symbol)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(isSelected ? AnyShapeStyle(color.gradient) : AnyShapeStyle(color.opacity(0.15)),
                            in: Capsule())
                .foregroundStyle(isSelected ? .white : color)
        }
        .buttonStyle(.plain)
    }
}
