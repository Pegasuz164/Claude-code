import SwiftUI

struct TypePill: View {
    let type: PokemonType
    var style: Style = .filled

    enum Style { case filled, onColor, compact }

    var body: some View {
        Label(type.frenchName, systemImage: type.symbol)
            .font(style == .compact ? .caption2.weight(.bold) : .subheadline.weight(.semibold))
            .lineLimit(1)
            .padding(.horizontal, style == .compact ? 8 : 12)
            .padding(.vertical, style == .compact ? 3 : 6)
            .background(background, in: Capsule())
            .foregroundStyle(.white)
    }

    private var background: AnyShapeStyle {
        switch style {
        case .filled: AnyShapeStyle(type.color.gradient)
        case .onColor, .compact: AnyShapeStyle(.white.opacity(0.25))
        }
    }
}

/// Disposition qui renvoie à la ligne quand la largeur est dépassée.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0, width: CGFloat = 0
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x > 0, x + size.width > maxWidth {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            x += size.width
            width = max(width, x)
            x += spacing
            rowHeight = max(rowHeight, size.height)
        }
        return CGSize(width: width, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX, y = bounds.minY, rowHeight: CGFloat = 0
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x > bounds.minX, x + size.width > bounds.maxX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }
            subview.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
