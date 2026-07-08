import SwiftUI

public struct SeaGlassShadow: Sendable {
    public let color: Color
    public let radius: CGFloat
    public let x: CGFloat
    public let y: CGFloat

    public init(
        color: Color = Color.cyan.opacity(0.28),
        radius: CGFloat = 18,
        x: CGFloat = 0,
        y: CGFloat = 10
    ) {
        self.color = color
        self.radius = radius
        self.x = x
        self.y = y
    }
}

public enum SeaGlassDesignSystem {
    public static let cyan = Color.cyan
    public static let aqua = Color(red: 0.20, green: 0.92, blue: 1.0)
    public static let deepNavy = Color(red: 0.02, green: 0.05, blue: 0.10)

    public static let aquaGradient = LinearGradient(
        colors: [Color.cyan.opacity(0.55), .blue.opacity(0.20), .white.opacity(0.12)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    public static let kelp = LinearGradient(
        colors: [.green.opacity(0.48), .teal.opacity(0.25), .white.opacity(0.12)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    public static let coral = LinearGradient(
        colors: [.orange.opacity(0.40), .pink.opacity(0.26), .white.opacity(0.12)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )

    public static let panelShadow = SeaGlassShadow(
        color: Color.cyan.opacity(0.25),
        radius: 22,
        x: 0,
        y: 12
    )

    public static let cardRadius: CGFloat = 32
}

public struct SeaGlassPanel: ViewModifier {
    public func body(content: Content) -> some View {
        content
            .padding()
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: SeaGlassDesignSystem.cardRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: SeaGlassDesignSystem.cardRadius, style: .continuous)
                    .stroke(SeaGlassDesignSystem.aquaGradient, lineWidth: 1.5)
            }
            .shadow(
                color: SeaGlassDesignSystem.panelShadow.color,
                radius: SeaGlassDesignSystem.panelShadow.radius,
                x: SeaGlassDesignSystem.panelShadow.x,
                y: SeaGlassDesignSystem.panelShadow.y
            )
    }
}

public extension View {
    func seaGlassPanel() -> some View { modifier(SeaGlassPanel()) }
}
