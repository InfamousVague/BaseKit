import SwiftUI

// Text & icon animations from the AnimationType vocabulary that need their
// own views: typewriter, slot-machine, decipher (text) and draw-in (icon).

/// Animated text supporting the text-specific AnimationType cases.
public struct BaseAnimatedText: View {
    @Environment(\.baseColors) private var colors

    private let target: String
    private let type: AnimationType
    private var style: TypeStyle = TypeScale.lg
    private var tone: TextTone = .primary
    /// Bump to replay.
    private var trigger: Int = 0

    @State private var shown = ""
    @State private var scramble = ""
    @State private var task: Task<Void, Never>?

    public init(_ target: String, _ type: AnimationType = .typewriter) {
        self.target = target
        self.type = type
    }

    public var body: some View {
        Text(displayString)
            .font(mono ? BaseFont.mono(size: style.size, weight: style.weight)
                       : BaseFont.sans(size: style.size, weight: style.weight))
            .foregroundStyle(color)
            .onAppear { run() }
            .onChange(of: trigger) { _, _ in run() }
            .onDisappear { task?.cancel() }
    }

    private var displayString: String {
        switch type {
        case .decipher: return scramble.isEmpty ? shown : scramble
        default: return shown
        }
    }

    private var mono: Bool { type == .decipher || type == .slotMachine }

    private var color: Color {
        switch tone {
        case .primary: return colors.textPrimary
        case .secondary: return colors.textSecondary
        case .tertiary: return colors.textTertiary
        case .accent: return colors.accentText
        default: return colors.textPrimary
        }
    }

    private func run() {
        task?.cancel()
        shown = ""
        scramble = ""
        task = Task { @MainActor in
            switch type {
            case .typewriter: await typewriter()
            case .slotMachine: await slotMachine()
            case .decipher: await decipher()
            default: shown = target
            }
        }
    }

    private func sleep(_ ms: UInt64) async {
        try? await Task.sleep(nanoseconds: ms * 1_000_000)
    }

    private func typewriter() async {
        for ch in target {
            if Task.isCancelled { return }
            shown.append(ch)
            await sleep(45)
        }
    }

    private func slotMachine() async {
        let glyphs = Array("ABCDEFGHJKLMNPQRSTUVWXYZ0123456789")
        let chars = Array(target)
        var out = Array(repeating: " ", count: chars.count)
        for i in chars.indices {
            for spin in 0..<6 {
                if Task.isCancelled { return }
                out[i] = String(glyphs[(i + spin) % glyphs.count])
                shown = out.joined()
                await sleep(28)
            }
            out[i] = String(chars[i])
            shown = out.joined()
            await sleep(18)
        }
    }

    private func decipher() async {
        let glyphs = Array("!<>-_\\/[]{}—=+*^?#")
        let chars = Array(target)
        for reveal in 0...chars.count {
            if Task.isCancelled { return }
            var s = ""
            for (i, ch) in chars.enumerated() {
                if i < reveal {
                    s.append(ch)
                } else if ch == " " {
                    s.append(" ")
                } else {
                    s.append(glyphs[(i + reveal) % glyphs.count])
                }
            }
            scramble = s
            await sleep(40)
        }
        scramble = ""
        shown = target
    }

    public func scale(_ s: TypeStyle) -> BaseAnimatedText { var c = self; c.style = s; return c }
    public func tone(_ t: TextTone) -> BaseAnimatedText { var c = self; c.tone = t; return c }
    public func replay(_ trigger: Int) -> BaseAnimatedText { var c = self; c.trigger = trigger; return c }
}

/// Icon that draws itself in with a stroke-reveal (AnimationType.drawIn),
/// approximated by a mask wipe over an SF Symbol.
public struct BaseDrawInIcon: View {
    @Environment(\.baseColors) private var colors
    private let systemName: String
    private var iconSize: CGFloat = 40
    private var trigger: Int = 0
    @State private var progress: CGFloat = 0

    public init(_ systemName: String) { self.systemName = systemName }

    public var body: some View {
        Image(systemName: systemName)
            .font(.system(size: iconSize, weight: .regular))
            .foregroundStyle(colors.accent)
            .mask(alignment: .leading) {
                Rectangle().scaleEffect(x: progress, y: 1, anchor: .leading)
            }
            .onAppear { animate() }
            .onChange(of: trigger) { _, _ in animate() }
    }

    private func animate() {
        progress = 0
        withAnimation(.easeInOut(duration: Duration.slow)) { progress = 1 }
    }

    public func size(_ s: CGFloat) -> BaseDrawInIcon { var c = self; c.iconSize = s; return c }
    public func replay(_ trigger: Int) -> BaseDrawInIcon { var c = self; c.trigger = trigger; return c }
}
