import SwiftUI

// Animation tokens (port of tokens/animation.ts): durations, easings, the
// canonical AnimationType vocabulary, and the support map.

public enum Duration {
    public static let instant: Double = 0
    public static let fast: Double = 0.1
    public static let normal: Double = 0.2
    public static let slow: Double = 0.4
    public static let slower: Double = 0.6
    public static let slowest: Double = 1.0
}

public enum Easing {
    // cubic-bezier curves mapped to SwiftUI timing curves.
    public static let `default` = Animation.timingCurve(0.4, 0, 0.2, 1, duration: Duration.normal)
    public static let easeIn = Animation.timingCurve(0.4, 0, 1, 1, duration: Duration.normal)
    public static let easeOut = Animation.timingCurve(0, 0, 0.2, 1, duration: Duration.normal)
    public static let easeInOut = Animation.timingCurve(0.4, 0, 0.2, 1, duration: Duration.normal)
    public static let bounce = Animation.timingCurve(0.34, 1.56, 0.64, 1, duration: Duration.normal)
    public static let spring = Animation.timingCurve(0.22, 1.25, 0.36, 1, duration: Duration.slow)
}

public enum Transition {
    public static let fast = Animation.timingCurve(0.4, 0, 0.2, 1, duration: Duration.fast)
    public static let normal = Animation.timingCurve(0.4, 0, 0.2, 1, duration: Duration.normal)
    public static let slow = Animation.timingCurve(0.4, 0, 0.2, 1, duration: Duration.slow)
    public static let bounce = Animation.timingCurve(0.34, 1.56, 0.64, 1, duration: Duration.normal)
    public static let spring = Animation.timingCurve(0.22, 1.25, 0.36, 1, duration: Duration.slow)
}

/// The canonical list of animation types every component can reference.
public enum AnimationType: String, CaseIterable, Sendable {
    // Entrance
    case fadeIn = "fade-in"
    case slideUp = "slide-up"
    case slideDown = "slide-down"
    case slideLeft = "slide-left"
    case slideRight = "slide-right"
    case scaleIn = "scale-in"
    case pop = "pop"
    // Exit
    case fadeOut = "fade-out"
    case slideOutUp = "slide-out-up"
    case slideOutDown = "slide-out-down"
    case scaleOut = "scale-out"
    // Continuous / attention
    case pulse = "pulse"
    case shake = "shake"
    case spin = "spin"
    case ping = "ping"
    // Text-specific
    case slotMachine = "slot-machine"
    case decipher = "decipher"
    case typewriter = "typewriter"
    case highlightMatch = "highlight-match"
    // Icon-specific
    case drawIn = "draw-in"
    // Layout
    case collapse = "collapse"
    case expand = "expand"
}
