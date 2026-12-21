import SwiftUI

/// Une Poké Ball dessinée en traits, utilisée comme filigrane.
struct PokeballView: View {
    var body: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)
            let line = size * 0.09
            ZStack {
                Circle().stroke(lineWidth: line)
                Rectangle().frame(height: line)
                Circle()
                    .frame(width: size * 0.42, height: size * 0.42)
                    .blendMode(.destinationOut)
                Circle()
                    .stroke(lineWidth: line)
                    .frame(width: size * 0.3, height: size * 0.3)
            }
            .frame(width: size, height: size)
            .compositingGroup()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .aspectRatio(1, contentMode: .fit)
    }
}
