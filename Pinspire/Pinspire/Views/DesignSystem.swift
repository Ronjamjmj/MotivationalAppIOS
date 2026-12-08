import SwiftUI

// MARK: - Color helpers (hex → SwiftUI Color)
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8)  & 0xFF) / 255
        let b = Double(int         & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

// MARK: - App-wide colours (matches Assets.xcassets)
extension Color {
    static let pastelPink    = Color(hex: "#F7A8C4")
    static let pastelPurple  = Color(hex: "#C9A8E2")
    static let pastelBlue    = Color(hex: "#A8D8EA")
    static let pastelYellow  = Color(hex: "#FDEEA3")
    static let pastelGreen   = Color(hex: "#B5EAD7")
    static let backgroundCream = Color(hex: "#FDF8F5")
    static let textDark      = Color(hex: "#3D2C2C")
    static let textMuted     = Color(hex: "#9E8585")
}

// MARK: - Gradient helpers
extension LinearGradient {
    static let pinGradient = LinearGradient(
        colors: [.pastelPink, .pastelPurple],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// MARK: - Reusable card shape
struct PastelCard: ViewModifier {
    var color: Color = .white
    var cornerRadius: CGFloat = 18

    func body(content: Content) -> some View {
        content
            .background(color)
            .cornerRadius(cornerRadius)
            .shadow(color: .black.opacity(0.07), radius: 8, x: 0, y: 4)
    }
}

extension View {
    func pastelCard(color: Color = .white, cornerRadius: CGFloat = 18) -> some View {
        modifier(PastelCard(color: color, cornerRadius: cornerRadius))
    }
}

// MARK: - Masonry (variable-height 2-column grid)
struct MasonryLayout: Layout {
    var columns: Int = 2
    var spacing: CGFloat = 12

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let totalWidth = proposal.width ?? 0
        let colWidth = (totalWidth - spacing * CGFloat(columns - 1)) / CGFloat(columns)
        var colHeights = [CGFloat](repeating: 0, count: columns)

        for subview in subviews {
            let col = colHeights.enumerated().min(by: { $0.element < $1.element })!.offset
            let size = subview.sizeThatFits(ProposedViewSize(width: colWidth, height: nil))
            colHeights[col] += size.height + spacing
        }

        return CGSize(width: totalWidth, height: colHeights.max() ?? 0)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let colWidth = (bounds.width - spacing * CGFloat(columns - 1)) / CGFloat(columns)
        var colHeights = [CGFloat](repeating: 0, count: columns)

        for subview in subviews {
            let col = colHeights.enumerated().min(by: { $0.element < $1.element })!.offset
            let size = subview.sizeThatFits(ProposedViewSize(width: colWidth, height: nil))
            let x = bounds.minX + CGFloat(col) * (colWidth + spacing)
            let y = bounds.minY + colHeights[col]
            subview.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(width: colWidth, height: size.height))
            colHeights[col] += size.height + spacing
        }
    }
}
