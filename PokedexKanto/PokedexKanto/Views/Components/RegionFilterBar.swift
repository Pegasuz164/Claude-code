import SwiftUI

struct RegionFilterBar: View {
    @Binding var selection: Region?

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chip(title: "Toutes", subtitle: "1 à 9", isSelected: selection == nil) {
                    selection = nil
                }
                ForEach(Region.allCases) { region in
                    chip(title: region.name, subtitle: "Gén. \(region.generationNumber)",
                         isSelected: selection == region) {
                        selection = selection == region ? nil : region
                    }
                }
            }
            .padding(.horizontal)
        }
        .sensoryFeedback(.selection, trigger: selection)
    }

    private func chip(title: String, subtitle: String, isSelected: Bool,
                      action: @escaping () -> Void) -> some View {
        Button {
            withAnimation(.snappy) { action() }
        } label: {
            VStack(spacing: 1) {
                Text(title).font(.subheadline.weight(.bold))
                Text(subtitle).font(.caption2).opacity(0.8)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 6)
            .background(isSelected ? AnyShapeStyle(Color.red.gradient) : AnyShapeStyle(Color(.secondarySystemGroupedBackground)),
                        in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
    }
}
