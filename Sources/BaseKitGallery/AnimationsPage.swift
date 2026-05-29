import SwiftUI
import BaseKit

/// Foundations → Animations. A replayable showcase of the Base AnimationType
/// vocabulary: entrance transitions + continuous attention effects. Tap any
/// tile (or "Replay all") to play it again.
struct AnimationsPage: View {
    @Environment(\.baseColors) private var colors
    @State private var globalReplay = 0

    private let entrance: [AnimationType] = [
        .fadeIn, .scaleIn, .pop, .slideUp, .slideDown, .slideLeft, .slideRight,
    ]
    private let attention: [AnimationType] = [.pulse, .spin, .shake, .ping]

    private let columns = [GridItem(.adaptive(minimum: 150), spacing: Spacing.sp3)]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sp6) {
            HStack {
                BaseText("Entrance").scale(TypeScale.lg).weight(.semibold)
                Spacer()
                BaseButton("Replay all", action: { globalReplay += 1 })
                    .variant(.outline).size(.sm).iconLeft("arrow.clockwise")
            }
            LazyVGrid(columns: columns, spacing: Spacing.sp3) {
                ForEach(entrance, id: \.self) { AnimTile(type: $0, globalReplay: $globalReplay) }
            }

            BaseText("Attention").scale(TypeScale.lg).weight(.semibold)
                .padding(.top, Spacing.sp4)
            LazyVGrid(columns: columns, spacing: Spacing.sp3) {
                ForEach(attention, id: \.self) { AnimTile(type: $0, globalReplay: $globalReplay) }
            }

            BaseText("Text & Icon").scale(TypeScale.lg).weight(.semibold)
                .padding(.top, Spacing.sp4)
            LazyVGrid(columns: columns, spacing: Spacing.sp3) {
                TextAnimTile(type: .typewriter, globalReplay: $globalReplay)
                TextAnimTile(type: .slotMachine, globalReplay: $globalReplay)
                TextAnimTile(type: .decipher, globalReplay: $globalReplay)
                TextAnimTile(type: .drawIn, globalReplay: $globalReplay)
            }
        }
    }
}

private struct AnimTile: View {
    @Environment(\.baseColors) private var colors
    let type: AnimationType
    @Binding var globalReplay: Int
    @State private var localReplay = 0

    var body: some View {
        VStack(spacing: Spacing.sp3) {
            ZStack { AnimEffect(type: type) }
                .frame(maxWidth: .infinity)
                .frame(height: 88)
                .id(globalReplay + localReplay)   // recreate → replay
            BaseText(type.rawValue).scale(TypeScale.xs).tone(.tertiary).monospaced()
        }
        .padding(Spacing.sp4)
        .background(colors.bgSecondary)
        .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                .strokeBorder(colors.borderDefault, lineWidth: 1)
        )
        .contentShape(Rectangle())
        .onTapGesture { localReplay += 1 }
        .help("Tap to replay")
    }
}

private struct AnimEffect: View {
    @Environment(\.baseColors) private var colors
    let type: AnimationType
    @State private var shown = false
    @State private var shake: CGFloat = 0

    private var sample: some View {
        RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
            .fill(colors.accent)
            .frame(width: 44, height: 44)
            .overlay(
                Image(systemName: "sparkle")
                    .foregroundStyle(colors.accentForeground)
            )
    }

    var body: some View {
        Group {
            switch type {
            case .pulse: sample.basePulse()
            case .spin: sample.baseSpin()
            case .ping: sample.basePing()
            case .shake:
                sample.baseShake(trigger: shake)
                    .onAppear { withAnimation(.easeInOut(duration: Duration.slow)) { shake = 1 } }
            default:
                if shown {
                    sample.transition(AnyTransition.base(type) ?? .opacity)
                }
            }
        }
        .onAppear { withAnimation(Easing.default.delay(0.05)) { shown = true } }
    }
}

private struct TextAnimTile: View {
    @Environment(\.baseColors) private var colors
    let type: AnimationType
    @Binding var globalReplay: Int
    @State private var localReplay = 0

    var body: some View {
        VStack(spacing: Spacing.sp3) {
            ZStack {
                if type == .drawIn {
                    BaseDrawInIcon("scribble.variable").size(40).replay(globalReplay + localReplay)
                } else {
                    BaseAnimatedText(sample, type).scale(TypeScale.lg).replay(globalReplay + localReplay)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 88)
            BaseText(type.rawValue).scale(TypeScale.xs).tone(.tertiary).monospaced()
        }
        .padding(Spacing.sp4)
        .background(colors.bgSecondary)
        .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                .strokeBorder(colors.borderDefault, lineWidth: 1)
        )
        .contentShape(Rectangle())
        .onTapGesture { localReplay += 1 }
        .help("Tap to replay")
    }

    private var sample: String {
        switch type {
        case .typewriter: return "Typewriter"
        case .slotMachine: return "SLOT"
        case .decipher: return "Decipher"
        default: return "BaseKit"
        }
    }
}
