import SwiftUI

// ---------------------------------------------------------------------------
// Reusable animation utilities — SwiftUI implementations of the Base
// AnimationType vocabulary (tokens/animation.ts). Entrance types are exposed
// as `AnyTransition` presets; continuous "attention" types as view modifiers.
// ---------------------------------------------------------------------------

public extension AnyTransition {
    static var baseFadeIn: AnyTransition { .opacity }
    static var baseScaleIn: AnyTransition { .scale(scale: 0.85).combined(with: .opacity) }
    static var basePop: AnyTransition {
        .asymmetric(insertion: .scale(scale: 0.6).combined(with: .opacity),
                    removal: .scale(scale: 0.9).combined(with: .opacity))
    }
    static var baseSlideUp: AnyTransition { .move(edge: .bottom).combined(with: .opacity) }
    static var baseSlideDown: AnyTransition { .move(edge: .top).combined(with: .opacity) }
    static var baseSlideLeft: AnyTransition { .move(edge: .trailing).combined(with: .opacity) }
    static var baseSlideRight: AnyTransition { .move(edge: .leading).combined(with: .opacity) }

    /// Map an AnimationType to its entrance transition (nil for non-entrance).
    static func base(_ type: AnimationType) -> AnyTransition? {
        switch type {
        case .fadeIn: return .baseFadeIn
        case .scaleIn: return .baseScaleIn
        case .pop: return .basePop
        case .slideUp: return .baseSlideUp
        case .slideDown: return .baseSlideDown
        case .slideLeft: return .baseSlideLeft
        case .slideRight: return .baseSlideRight
        default: return nil
        }
    }
}

// MARK: - Continuous attention effects

private struct PulseEffect: ViewModifier {
    let active: Bool
    @State private var on = false
    func body(content: Content) -> some View {
        content
            .scaleEffect(active && on ? 1.08 : 1)
            .opacity(active && on ? 0.85 : 1)
            .animation(active ? .easeInOut(duration: Duration.slow).repeatForever(autoreverses: true) : .default, value: on)
            .onAppear { on = true }
    }
}

private struct SpinEffect: ViewModifier {
    let active: Bool
    @State private var angle: Double = 0
    func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(angle))
            .onAppear { if active { withAnimation(.linear(duration: Duration.slowest).repeatForever(autoreverses: false)) { angle = 360 } } }
    }
}

private struct ShakeEffect: ViewModifier, Animatable {
    var amount: CGFloat = 8
    var shakes: CGFloat = 3
    var animatableData: CGFloat
    func body(content: Content) -> some View {
        content.offset(x: amount * sin(animatableData * .pi * shakes))
    }
}

private struct PingEffect: ViewModifier {
    let active: Bool
    @Environment(\.baseColors) private var colors
    @State private var animate = false
    func body(content: Content) -> some View {
        content.background(
            GeometryReader { geo in
                Circle()
                    .stroke(colors.accent, lineWidth: 2)
                    .scaleEffect(animate ? 2 : 1)
                    .opacity(animate ? 0 : 0.7)
                    .frame(width: geo.size.width, height: geo.size.height)
                    .animation(active ? .easeOut(duration: Duration.slow).repeatForever(autoreverses: false) : .default, value: animate)
                    .onAppear { animate = true }
            }
        )
    }
}

public extension View {
    /// Continuous breathing scale/opacity (AnimationType.pulse).
    func basePulse(active: Bool = true) -> some View { modifier(PulseEffect(active: active)) }
    /// Continuous rotation (AnimationType.spin).
    func baseSpin(active: Bool = true) -> some View { modifier(SpinEffect(active: active)) }
    /// Horizontal shake keyed off a trigger value (AnimationType.shake).
    func baseShake(trigger: CGFloat) -> some View { modifier(ShakeEffect(animatableData: trigger)) }
    /// Expanding ripple ring (AnimationType.ping).
    func basePing(active: Bool = true) -> some View { modifier(PingEffect(active: active)) }
}
