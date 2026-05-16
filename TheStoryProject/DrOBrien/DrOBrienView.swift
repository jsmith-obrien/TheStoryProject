#if canImport(UIKit)
import SwiftUI
import UIKit

// MARK: - Dr. O'Brien View
// LCARS-inspired Starfleet Sickbay theme. Full-screen game presented as a
// fullScreenCover from BackCoverView. Drives a DrOBrienGame.
//
// Controls:
//   - On-screen 8-bit gamepad across the bottom: D-pad (left/right/down,
//     up inert) on the left, SLAM + PAUSE in the middle, two round
//     rotate buttons on the right. D-pad auto-repeats while held.
//   - Board gestures still work too: drag to slide, tap to rotate CW,
//     two-finger tap to rotate CCW, hard swipe down to slam.
//
// onClose(finalScore:) is invoked on dismiss / game-over / victory so
// BackCoverView can persist the high score.

struct DrOBrienView: View {
    let highScore: Int
    let onClose: (Int) -> Void

    @StateObject private var game = DrOBrienGame()
    @State private var stars: [StarSpec] = StarFieldView.makeStars(count: 90)
    @State private var clearBursts: [ClearBurst] = []

    // Engagement date Easter egg — 5/11/08, the gazebo proposal.
    private let stardate: String = "STARDATE 11.05.2008"

    var body: some View {
        OrientedContainer(preferred: .landscape) {
            gameBody
        }
        .ignoresSafeArea()
    }

    private var gameBody: some View {
        ZStack {
            // Deep-space backdrop
            spaceBackground

            // Subtle starfield
            StarFieldView(stars: stars)
                .allowsHitTesting(false)
                .opacity(0.55)

            GeometryReader { geo in
                let layout = Layout(size: geo.size)

                VStack(spacing: 0) {
                    TopBar(
                        title: "DR. O'BRIEN",
                        subtitle: "SICKBAY · INFIRMARY",
                        stardate: stardate,
                        onClose: { onClose(game.score) }
                    )
                    .frame(height: layout.topBarHeight)

                    HStack(alignment: .top, spacing: 0) {
                        // CENTER — board + chain bonus float
                        ZStack {
                            BoardView(
                                game: game,
                                cellSize: layout.cellSize,
                                onClearBurst: { burst in
                                    clearBursts.append(burst)
                                },
                                rotateAction: { game.rotateClockwise() },
                                hardDropAction: { game.hardDrop() },
                                softDropAction: { game.softDrop() }
                            )

                            ChainBurstOverlay(chain: game.chain, bonus: game.lastChainBonus)

                            // Particle bursts layered on top of board
                            ForEach(clearBursts) { burst in
                                ParticleBurstView(burst: burst) {
                                    clearBursts.removeAll { $0.id == burst.id }
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)

                        // RIGHT — score readouts + next pill
                        InfoPanel(
                            game: game,
                            highScore: max(highScore, game.score)
                        )
                        .frame(width: layout.infoWidth)
                        .padding(.leading, 8)
                        .padding(.trailing, 14)
                    }
                    .frame(maxHeight: .infinity)

                    GamepadBar(game: game)
                        .frame(height: layout.controllerHeight)
                }
            }

            // Modal overlays
            switch game.phase {
            case .waiting:    startScreen
            case .paused:     pausedScreen
            case .gameOver:   gameOverScreen
            case .victory:    victoryScreen
            default:          EmptyView()
            }
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - Background

    private var spaceBackground: some View {
        LinearGradient(
            colors: [
                Color(red: 0.02, green: 0.02, blue: 0.04),
                Color(red: 0.06, green: 0.04, blue: 0.10),
                Color(red: 0.03, green: 0.04, blue: 0.08)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }

    // MARK: - Overlays

    private var startScreen: some View {
        OverlayCard {
            VStack(spacing: 18) {
                Text("DR. O'BRIEN")
                    .font(.system(size: 42, weight: .heavy, design: .rounded))
                    .tracking(8)
                    .foregroundColor(LCARS.amber)

                Text("clear the contagion · level the patient")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .tracking(2)
                    .foregroundColor(LCARS.salmon.opacity(0.85))
                    .textCase(.lowercase)

                Text(stardate)
                    .font(.system(size: 10, weight: .regular, design: .monospaced))
                    .tracking(3)
                    .foregroundColor(LCARS.teal.opacity(0.75))
                    .padding(.top, 4)

                LevelDial(level: $game.level)
                    .padding(.top, 16)

                HStack(spacing: 12) {
                    LCARSButton(
                        title: "ENGAGE",
                        symbol: "play.fill",
                        color: LCARS.amber,
                        wide: true
                    ) {
                        Haptic.medium()
                        game.start(level: max(1, game.level))
                    }

                    LCARSButton(
                        title: "DISMISS",
                        symbol: "xmark",
                        color: LCARS.violet,
                        wide: false
                    ) {
                        onClose(game.score)
                    }
                }
                .padding(.top, 12)
            }
            .padding(.horizontal, 36)
            .padding(.vertical, 32)
        }
    }

    private var pausedScreen: some View {
        OverlayCard {
            VStack(spacing: 16) {
                Text("PAUSED")
                    .font(.system(size: 36, weight: .heavy, design: .rounded))
                    .tracking(10)
                    .foregroundColor(LCARS.teal)

                Text("the bridge will hold")
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .tracking(2)
                    .foregroundColor(LCARS.salmon.opacity(0.7))
                    .textCase(.lowercase)

                HStack(spacing: 12) {
                    LCARSButton(title: "RESUME", symbol: "play.fill", color: LCARS.amber, wide: true) {
                        game.togglePause()
                    }
                    LCARSButton(title: "ABORT", symbol: "xmark", color: LCARS.violet, wide: false) {
                        onClose(game.score)
                    }
                }
                .padding(.top, 8)
            }
            .padding(.horizontal, 36)
            .padding(.vertical, 28)
        }
    }

    private var gameOverScreen: some View {
        OverlayCard {
            VStack(spacing: 16) {
                Text("PATIENT LOST")
                    .font(.system(size: 30, weight: .heavy, design: .rounded))
                    .tracking(6)
                    .foregroundColor(LCARS.violet)

                Text("the contagion overran the lattice")
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .tracking(2)
                    .foregroundColor(LCARS.salmon.opacity(0.75))
                    .textCase(.lowercase)
                    .multilineTextAlignment(.center)

                HStack(spacing: 28) {
                    StatTile(label: "FINAL", value: "\(game.score)")
                    StatTile(label: "BEST",  value: "\(max(highScore, game.score))")
                }
                .padding(.top, 6)

                HStack(spacing: 12) {
                    LCARSButton(title: "TRY AGAIN", symbol: "arrow.clockwise", color: LCARS.amber, wide: true) {
                        Haptic.medium()
                        game.start(level: game.level)
                    }
                    LCARSButton(title: "DISMISS", symbol: "xmark", color: LCARS.violet, wide: false) {
                        onClose(game.score)
                    }
                }
                .padding(.top, 8)
            }
            .padding(.horizontal, 36)
            .padding(.vertical, 28)
        }
    }

    private var victoryScreen: some View {
        OverlayCard {
            VStack(spacing: 16) {
                Text("PATIENT CLEARED")
                    .font(.system(size: 32, weight: .heavy, design: .rounded))
                    .tracking(6)
                    .foregroundColor(LCARS.teal)

                Text("nicely done, doctor")
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .tracking(2)
                    .foregroundColor(LCARS.salmon.opacity(0.85))
                    .textCase(.lowercase)

                HStack(spacing: 28) {
                    StatTile(label: "SCORE", value: "\(game.score)")
                    StatTile(label: "LEVEL", value: "\(game.level)")
                }
                .padding(.top, 6)

                HStack(spacing: 12) {
                    LCARSButton(title: "NEXT LEVEL", symbol: "arrow.right", color: LCARS.amber, wide: true) {
                        Haptic.success()
                        game.start(level: game.level + 1)
                    }
                    LCARSButton(title: "DISMISS", symbol: "xmark", color: LCARS.violet, wide: false) {
                        onClose(game.score)
                    }
                }
                .padding(.top, 8)
            }
            .padding(.horizontal, 36)
            .padding(.vertical, 28)
        }
    }
}

// MARK: - Layout

private struct Layout {
    let size: CGSize

    var topBarHeight: CGFloat { 58 }
    // On-screen gamepad strip across the bottom. Taller than the old
    // decorative bar — it now holds the D-pad and rotate buttons.
    var controllerHeight: CGFloat {
        max(150, min(180, size.height * 0.24))
    }
    var infoWidth: CGFloat {
        max(150, min(200, size.width * 0.20))
    }
    var boardAreaWidth: CGFloat {
        size.width - infoWidth - 44
    }
    var boardAreaHeight: CGFloat {
        size.height - topBarHeight - controllerHeight - 40
    }
    var cellSize: CGFloat {
        let byHeight = boardAreaHeight / CGFloat(DrOBrienGame.rows)
        let byWidth = boardAreaWidth / CGFloat(DrOBrienGame.cols)
        return min(byHeight, byWidth)
    }
}

// MARK: - LCARS Color Palette

private enum LCARS {
    static let amber   = Color(red: 0.98, green: 0.66, blue: 0.20)
    static let amberDk = Color(red: 0.74, green: 0.42, blue: 0.06)
    static let teal    = Color(red: 0.32, green: 0.78, blue: 0.84)
    static let violet  = Color(red: 0.66, green: 0.45, blue: 0.86)
    static let salmon  = Color(red: 0.99, green: 0.55, blue: 0.49)
    static let gold    = Color(red: 0.92, green: 0.78, blue: 0.40)
    static let panel   = Color(red: 0.07, green: 0.06, blue: 0.10)
    static let panelDk = Color(red: 0.04, green: 0.04, blue: 0.07)
    static let frame   = Color(red: 0.12, green: 0.12, blue: 0.18)
    static let ink     = Color(red: 0.06, green: 0.04, blue: 0.01)
    static let dim     = Color(red: 0.55, green: 0.50, blue: 0.45)
}

// MARK: - Top Bar

private struct TopBar: View {
    let title: String
    let subtitle: String
    let stardate: String
    let onClose: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            // Left elbow + title block
            HStack(spacing: 0) {
                LCARSElbow(corner: .topLeading)
                    .fill(LCARS.amber)
                    .frame(width: 60, height: 58)

                Capsule()
                    .fill(LCARS.amber)
                    .frame(height: 36)
                    .frame(width: 16)
            }

            // Title
            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .font(.system(size: 22, weight: .heavy, design: .rounded))
                    .tracking(6)
                    .foregroundColor(LCARS.amber)
                Text(subtitle)
                    .font(.system(size: 9, weight: .medium, design: .rounded))
                    .tracking(4)
                    .foregroundColor(LCARS.salmon.opacity(0.85))
            }

            Spacer()

            // Stardate
            Text(stardate)
                .font(.system(size: 10, weight: .regular, design: .monospaced))
                .tracking(2)
                .foregroundColor(LCARS.teal)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule().fill(LCARS.panel)
                        .overlay(Capsule().stroke(LCARS.teal.opacity(0.4), lineWidth: 1))
                )

            // Close
            Button(action: onClose) {
                ZStack {
                    Circle()
                        .fill(LCARS.violet)
                        .frame(width: 38, height: 38)
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .heavy))
                        .foregroundColor(LCARS.ink)
                }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Close")
            .padding(.trailing, 12)
        }
        .padding(.leading, 0)
        .padding(.vertical, 0)
    }
}

// MARK: - LCARS Elbow Shape
// Quarter-circle that joins the top bar to a side rail. Filled bar with a
// rounded outer corner and a square-ish inside notch.

private struct LCARSElbow: Shape {
    enum Corner { case topLeading, topTrailing, bottomLeading, bottomTrailing }
    let corner: Corner

    func path(in rect: CGRect) -> Path {
        let r = min(rect.width, rect.height) * 0.65

        switch corner {
        case .topLeading:
            var p2 = Path()
            p2.move(to: CGPoint(x: rect.maxX, y: 0))
            p2.addLine(to: CGPoint(x: r, y: 0))
            p2.addArc(
                center: CGPoint(x: r, y: r),
                radius: r,
                startAngle: .degrees(-90),
                endAngle: .degrees(180),
                clockwise: true
            )
            p2.addLine(to: CGPoint(x: 0, y: rect.maxY))
            p2.addLine(to: CGPoint(x: r * 0.55, y: rect.maxY))
            p2.addLine(to: CGPoint(x: r * 0.55, y: r * 0.55))
            p2.addLine(to: CGPoint(x: rect.maxX, y: r * 0.55))
            p2.closeSubpath()
            return p2
        case .topTrailing:
            var p2 = Path()
            p2.move(to: CGPoint(x: 0, y: 0))
            p2.addLine(to: CGPoint(x: rect.maxX - r, y: 0))
            p2.addArc(
                center: CGPoint(x: rect.maxX - r, y: r),
                radius: r,
                startAngle: .degrees(-90),
                endAngle: .degrees(0),
                clockwise: false
            )
            p2.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            p2.addLine(to: CGPoint(x: rect.maxX - r * 0.55, y: rect.maxY))
            p2.addLine(to: CGPoint(x: rect.maxX - r * 0.55, y: r * 0.55))
            p2.addLine(to: CGPoint(x: 0, y: r * 0.55))
            p2.closeSubpath()
            return p2
        case .bottomLeading:
            var p2 = Path()
            p2.move(to: CGPoint(x: rect.maxX, y: 0))
            p2.addLine(to: CGPoint(x: r * 0.55, y: 0))
            p2.addLine(to: CGPoint(x: r * 0.55, y: rect.maxY - r * 0.55))
            p2.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - r * 0.55))
            p2.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            p2.addLine(to: CGPoint(x: r, y: rect.maxY))
            p2.addArc(
                center: CGPoint(x: r, y: rect.maxY - r),
                radius: r,
                startAngle: .degrees(90),
                endAngle: .degrees(180),
                clockwise: false
            )
            p2.addLine(to: CGPoint(x: 0, y: 0))
            p2.closeSubpath()
            return p2
        case .bottomTrailing:
            var p2 = Path()
            p2.move(to: CGPoint(x: 0, y: 0))
            p2.addLine(to: CGPoint(x: rect.maxX - r * 0.55, y: 0))
            p2.addLine(to: CGPoint(x: rect.maxX - r * 0.55, y: rect.maxY - r * 0.55))
            p2.addLine(to: CGPoint(x: 0, y: rect.maxY - r * 0.55))
            p2.addLine(to: CGPoint(x: 0, y: rect.maxY))
            p2.addLine(to: CGPoint(x: rect.maxX - r, y: rect.maxY))
            p2.addArc(
                center: CGPoint(x: rect.maxX - r, y: rect.maxY - r),
                radius: r,
                startAngle: .degrees(90),
                endAngle: .degrees(0),
                clockwise: true
            )
            p2.addLine(to: CGPoint(x: rect.maxX, y: 0))
            p2.closeSubpath()
            return p2
        }
    }
}

// MARK: - Gamepad Bar (bottom — 8-bit style controller)
// Replaces the old cramped left-hand LCARS column. Laid out the way a
// console emulator drops an on-screen pad over the play field: D-pad on
// the left (left / right / soft-drop-down; up is inert — there is no
// "up" in a pill-drop game), a Start/Select-style SLAM + PAUSE cluster
// in the middle, and two round rotate buttons on the right.

private struct GamepadBar: View {
    @ObservedObject var game: DrOBrienGame

    var body: some View {
        ZStack {
            // Controller deck
            RoundedRectangle(cornerRadius: 22)
                .fill(LCARS.panel)
                .overlay(
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(LCARS.amber.opacity(0.30), lineWidth: 1.5)
                )
                .padding(.horizontal, 14)
                .padding(.bottom, 8)

            HStack(spacing: 0) {
                DPad(game: game)
                    .padding(.leading, 44)

                Spacer(minLength: 12)

                centerCluster
                    .frame(maxWidth: 190)

                Spacer(minLength: 12)

                RotateCluster(game: game)
                    .padding(.trailing, 44)
            }
            .padding(.horizontal, 22)
            .padding(.bottom, 8)
        }
    }

    private var centerCluster: some View {
        VStack(spacing: 10) {
            PillPadButton(
                title: "SLAM",
                symbol: "arrow.down.to.line",
                color: LCARS.salmon
            ) {
                Haptic.medium()
                game.hardDrop()
            }
            PillPadButton(
                title: game.phase == .paused ? "RESUME" : "PAUSE",
                symbol: game.phase == .paused ? "play.fill" : "pause.fill",
                color: LCARS.gold
            ) {
                game.togglePause()
            }
        }
    }
}

// MARK: - D-Pad (left)

private struct DPad: View {
    @ObservedObject var game: DrOBrienGame

    private let pad: CGFloat = 46
    private let gap: CGFloat = 4

    var body: some View {
        VStack(spacing: gap) {
            // Up — present for the familiar cross silhouette but inert.
            dpadFace(symbol: "chevron.up", active: false)

            HStack(spacing: gap) {
                HoldRepeatButton {
                    Haptic.light(); game.moveLeft()
                } label: {
                    dpadFace(symbol: "chevron.left", active: true)
                }

                RoundedRectangle(cornerRadius: 8)
                    .fill(LCARS.frame)
                    .frame(width: pad, height: pad)

                HoldRepeatButton {
                    Haptic.light(); game.moveRight()
                } label: {
                    dpadFace(symbol: "chevron.right", active: true)
                }
            }

            HoldRepeatButton {
                Haptic.light(); game.softDrop()
            } label: {
                dpadFace(symbol: "chevron.down", active: true)
            }
        }
    }

    private func dpadFace(symbol: String, active: Bool) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(active ? LCARS.teal : LCARS.frame)
            Image(systemName: symbol)
                .font(.system(size: 18, weight: .heavy))
                .foregroundColor(active ? LCARS.ink : LCARS.dim.opacity(0.45))
        }
        .frame(width: pad, height: pad)
    }
}

// MARK: - Rotate Cluster (right — A/B style)

private struct RotateCluster: View {
    @ObservedObject var game: DrOBrienGame

    var body: some View {
        ZStack {
            // Counter-clockwise — lower-left (the "B" position)
            RoundButton(symbol: "arrow.counterclockwise", color: LCARS.violet) {
                Haptic.light(); game.rotateCounterClockwise()
            }
            .offset(x: -36, y: 26)

            // Clockwise — upper-right (the "A" position)
            RoundButton(symbol: "arrow.clockwise", color: LCARS.amber) {
                Haptic.light(); game.rotateClockwise()
            }
            .offset(x: 36, y: -26)
        }
        .frame(width: 156, height: 132)
    }
}

private struct RoundButton: View {
    let symbol: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(color)
                    .overlay(Circle().stroke(Color.white.opacity(0.18), lineWidth: 1))
                Image(systemName: symbol)
                    .font(.system(size: 24, weight: .heavy))
                    .foregroundColor(LCARS.ink)
            }
            .frame(width: 66, height: 66)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Pill Pad Button (center, Start/Select-style)

private struct PillPadButton: View {
    let title: String
    let symbol: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: symbol)
                    .font(.system(size: 13, weight: .heavy))
                Text(title)
                    .font(.system(size: 12, weight: .heavy, design: .rounded))
                    .tracking(2)
            }
            .foregroundColor(LCARS.ink)
            .frame(maxWidth: .infinity)
            .frame(height: 40)
            .background(Capsule().fill(color))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Hold-to-Repeat Button
// A press fires immediately, then auto-repeats while held — the classic
// D-pad feel. Without it, sliding the pill across the board cost one tap
// per cell, which is what made the old controls feel stiff. The repeat
// timer is added in .common run-loop mode so it keeps firing while the
// finger-down gesture is tracking.

private struct HoldRepeatButton<Label: View>: View {
    let action: () -> Void
    @ViewBuilder let label: () -> Label

    @State private var timer: Timer? = nil
    @State private var pressing = false

    private let initialDelay: TimeInterval = 0.22
    private let repeatInterval: TimeInterval = 0.07

    var body: some View {
        label()
            .scaleEffect(pressing ? 0.92 : 1)
            .animation(.easeOut(duration: 0.08), value: pressing)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in
                        guard !pressing else { return }
                        pressing = true
                        action()
                        startRepeating()
                    }
                    .onEnded { _ in
                        pressing = false
                        stopRepeating()
                    }
            )
            .onDisappear { stopRepeating() }
    }

    private func startRepeating() {
        stopRepeating()
        let delayTimer = Timer(timeInterval: initialDelay, repeats: false) { _ in
            let repeater = Timer(timeInterval: repeatInterval, repeats: true) { _ in
                action()
            }
            RunLoop.main.add(repeater, forMode: .common)
            timer = repeater
        }
        RunLoop.main.add(delayTimer, forMode: .common)
        timer = delayTimer
    }

    private func stopRepeating() {
        timer?.invalidate()
        timer = nil
    }
}

// MARK: - LCARS Button

private struct LCARSButton: View {
    var title: String? = nil
    let symbol: String
    let color: Color
    var wide: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if title != nil { Spacer(minLength: 4) }
                Image(systemName: symbol)
                    .font(.system(size: title == nil ? 18 : 14, weight: .heavy))
                if let title {
                    Text(title)
                        .font(.system(size: 11, weight: .heavy, design: .rounded))
                        .tracking(2)
                    Spacer(minLength: 4)
                }
            }
            .foregroundColor(LCARS.ink)
            .frame(maxWidth: wide ? .infinity : nil)
            .frame(minWidth: wide ? nil : 52, minHeight: 44)
            .padding(.horizontal, wide ? 8 : 0)
            .background(Capsule().fill(color))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Info Panel (right side)

private struct InfoPanel: View {
    @ObservedObject var game: DrOBrienGame
    let highScore: Int

    var body: some View {
        VStack(spacing: 8) {
            LCARSReadout(label: "SCORE", value: "\(game.score)", color: LCARS.amber)
            LCARSReadout(label: "BEST",  value: "\(highScore)", color: LCARS.salmon)
            LCARSReadout(label: "VIRUS", value: "\(game.virusCount)", color: LCARS.teal)
            LCARSReadout(label: "LEVEL", value: String(format: "%02d", game.level), color: LCARS.violet)

            // Next pill preview
            VStack(spacing: 6) {
                HStack {
                    Capsule().fill(LCARS.gold).frame(width: 12, height: 8)
                    Text("INCOMING")
                        .font(.system(size: 9, weight: .heavy, design: .rounded))
                        .tracking(3)
                        .foregroundColor(LCARS.gold)
                    Spacer()
                }
                .padding(.horizontal, 4)

                NextPillPreview(colors: game.nextColors)
                    .frame(height: 56)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 8)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(LCARS.panel)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(LCARS.gold.opacity(0.35), lineWidth: 1)
                            )
                    )
            }
            .padding(.top, 6)

            // Chain pulse readout
            ChainBadge(chain: game.chain)
                .padding(.top, 4)

            ChiefOBrienSprite()
                .padding(.top, 10)

            Spacer()

            // Stardate signature
            VStack(spacing: 3) {
                Text("// J.O.")
                    .font(.system(size: 9, weight: .medium, design: .monospaced))
                    .foregroundColor(LCARS.dim)
                Text("CHIEF · O'BRIEN")
                    .font(.system(size: 8, weight: .heavy, design: .rounded))
                    .tracking(2)
                    .foregroundColor(LCARS.salmon.opacity(0.5))
            }
            .padding(.bottom, 4)
        }
        .padding(.top, 10)
    }
}

private struct LCARSReadout: View {
    let label: String
    let value: String
    let color: Color

    var body: some View {
        HStack(spacing: 0) {
            Text(label)
                .font(.system(size: 10, weight: .heavy, design: .rounded))
                .tracking(2)
                .foregroundColor(LCARS.ink)
                .frame(width: 60, alignment: .center)
                .frame(height: 36)
                .background(Capsule().fill(color))

            Text(value)
                .font(.system(size: 22, weight: .heavy, design: .rounded))
                .monospacedDigit()
                .foregroundColor(color)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal, 10)
        }
        .frame(maxWidth: .infinity)
        .background(
            Capsule().fill(LCARS.panel)
                .overlay(Capsule().stroke(color.opacity(0.30), lineWidth: 1))
        )
    }
}

private struct NextPillPreview: View {
    let colors: (CapsuleColor, CapsuleColor)

    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height
            let cellSize = h * 0.95
            HStack(spacing: 0) {
                Spacer()
                PillCellView(
                    color: colors.0,
                    connection: .right,
                    size: cellSize,
                    clearing: false
                )
                PillCellView(
                    color: colors.1,
                    connection: .left,
                    size: cellSize,
                    clearing: false
                )
                Spacer()
            }
        }
    }
}

private struct ChainBadge: View {
    let chain: Int

    var body: some View {
        Group {
            if chain >= 2 {
                HStack(spacing: 6) {
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 12, weight: .heavy))
                    Text("CHAIN ×\(chain)")
                        .font(.system(size: 12, weight: .heavy, design: .rounded))
                        .tracking(2)
                }
                .foregroundColor(LCARS.ink)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Capsule().fill(LCARS.gold))
                .transition(.scale.combined(with: .opacity))
            } else {
                Color.clear.frame(height: 28)
            }
        }
        .animation(.spring(response: 0.32, dampingFraction: 0.6), value: chain)
    }
}

// MARK: - Stat Tile (used in overlays)

private struct StatTile: View {
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 4) {
            Text(label)
                .font(.system(size: 9, weight: .heavy, design: .rounded))
                .tracking(3)
                .foregroundColor(LCARS.salmon.opacity(0.7))
            Text(value)
                .font(.system(size: 28, weight: .heavy, design: .rounded))
                .monospacedDigit()
                .foregroundColor(LCARS.amber)
        }
    }
}

// MARK: - Level Dial

private struct LevelDial: View {
    @Binding var level: Int

    var body: some View {
        HStack(spacing: 10) {
            Button { level = max(1, level - 1) } label: {
                Image(systemName: "minus")
                    .font(.system(size: 14, weight: .heavy))
                    .foregroundColor(LCARS.ink)
                    .frame(width: 36, height: 36)
                    .background(Circle().fill(LCARS.teal))
            }
            .buttonStyle(.plain)

            VStack(spacing: 2) {
                Text("LEVEL")
                    .font(.system(size: 9, weight: .heavy, design: .rounded))
                    .tracking(3)
                    .foregroundColor(LCARS.salmon.opacity(0.7))
                Text(String(format: "%02d", level))
                    .font(.system(size: 30, weight: .heavy, design: .rounded))
                    .monospacedDigit()
                    .foregroundColor(LCARS.amber)
                    .frame(width: 76)
            }

            Button { level = min(20, level + 1) } label: {
                Image(systemName: "plus")
                    .font(.system(size: 14, weight: .heavy))
                    .foregroundColor(LCARS.ink)
                    .frame(width: 36, height: 36)
                    .background(Circle().fill(LCARS.teal))
            }
            .buttonStyle(.plain)
        }
    }
}

// MARK: - Overlay Card

private struct OverlayCard<Content: View>: View {
    let content: Content
    init(@ViewBuilder content: () -> Content) { self.content = content() }

    var body: some View {
        ZStack {
            Color.black.opacity(0.78).ignoresSafeArea()
            content
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(LCARS.panel)
                        .overlay(
                            RoundedRectangle(cornerRadius: 24)
                                .stroke(LCARS.amber.opacity(0.45), lineWidth: 2)
                        )
                )
        }
    }
}

// MARK: - Board

private struct BoardView: View {
    @ObservedObject var game: DrOBrienGame
    let cellSize: CGFloat
    let onClearBurst: (ClearBurst) -> Void
    let rotateAction: () -> Void
    let hardDropAction: () -> Void
    let softDropAction: () -> Void

    @State private var dragStartCol: Int? = nil
    @State private var lastSoftDropY: CGFloat = 0

    var body: some View {
        ZStack {
            // Outer LCARS frame
            RoundedRectangle(cornerRadius: 16)
                .fill(LCARS.panelDk)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(LCARS.amber.opacity(0.55), lineWidth: 2)
                )
                .frame(
                    width: cellSize * CGFloat(DrOBrienGame.cols) + 24,
                    height: cellSize * CGFloat(DrOBrienGame.rows) + 24
                )

            boardSurface
                .frame(
                    width: cellSize * CGFloat(DrOBrienGame.cols),
                    height: cellSize * CGFloat(DrOBrienGame.rows)
                )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onChange(of: game.board) { _, newBoard in
            spawnClearBurstsIfNeeded(board: newBoard)
        }
    }

    private var boardSurface: some View {
        ZStack {
            // Board background with subtle grid
            RoundedRectangle(cornerRadius: 8)
                .fill(LCARS.panel)

            // Grid lines (subtle)
            Canvas { ctx, size in
                let cs = cellSize
                for c in 1..<DrOBrienGame.cols {
                    var p = Path()
                    p.move(to: CGPoint(x: CGFloat(c) * cs, y: 0))
                    p.addLine(to: CGPoint(x: CGFloat(c) * cs, y: size.height))
                    ctx.stroke(p, with: .color(LCARS.amber.opacity(0.06)), lineWidth: 0.5)
                }
                for r in 1..<DrOBrienGame.rows {
                    var p = Path()
                    p.move(to: CGPoint(x: 0, y: CGFloat(r) * cs))
                    p.addLine(to: CGPoint(x: size.width, y: CGFloat(r) * cs))
                    ctx.stroke(p, with: .color(LCARS.amber.opacity(0.06)), lineWidth: 0.5)
                }
            }

            // Settled cells
            ForEach(0..<DrOBrienGame.rows, id: \.self) { r in
                ForEach(0..<DrOBrienGame.cols, id: \.self) { c in
                    cellAt(r: r, c: c)
                }
            }

            // Active pill
            if let pill = game.activePill {
                let (ar, ac) = pill.posA
                let (br, bc) = pill.posB

                PillCellView(
                    color: pill.colorA,
                    connection: pill.aConnection,
                    size: cellSize,
                    clearing: false
                )
                .position(
                    x: CGFloat(ac) * cellSize + cellSize / 2,
                    y: CGFloat(ar) * cellSize + cellSize / 2
                )
                .animation(.linear(duration: 0.08), value: ar)
                .animation(.spring(response: 0.18, dampingFraction: 0.85), value: ac)

                PillCellView(
                    color: pill.colorB,
                    connection: pill.bConnection,
                    size: cellSize,
                    clearing: false
                )
                .position(
                    x: CGFloat(bc) * cellSize + cellSize / 2,
                    y: CGFloat(br) * cellSize + cellSize / 2
                )
                .animation(.linear(duration: 0.08), value: br)
                .animation(.spring(response: 0.18, dampingFraction: 0.85), value: bc)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 4)
                .onChanged { value in
                    handleDragChanged(value)
                }
                .onEnded { value in
                    handleDragEnded(value)
                }
        )
        .onTapGesture {
            Haptic.light()
            rotateAction()
        }
    }

    private func cellAt(r: Int, c: Int) -> some View {
        let cell = game.board[r][c]
        return Group {
            if cell.kind == .virus {
                VirusView(color: cell.color, size: cellSize)
                    .opacity(cell.clearing ? 0 : 1)
                    .scaleEffect(cell.clearing ? 0.4 : 1)
                    .animation(.easeOut(duration: 0.30), value: cell.clearing)
            } else if cell.kind == .pill {
                PillCellView(
                    color: cell.color,
                    connection: cell.connection,
                    size: cellSize,
                    clearing: cell.clearing
                )
            }
        }
        .position(
            x: CGFloat(c) * cellSize + cellSize / 2,
            y: CGFloat(r) * cellSize + cellSize / 2
        )
    }

    // MARK: Drag handling

    private func handleDragChanged(_ value: DragGesture.Value) {
        guard let pill = game.activePill else { return }
        if dragStartCol == nil { dragStartCol = pill.col }

        let cellsX = Int((value.translation.width / cellSize).rounded())
        let target = (dragStartCol ?? pill.col) + cellsX
        if target != pill.col {
            game.moveTo(col: target)
        }

        // Soft drop on slow vertical drag (incremental)
        let dy = value.translation.height
        if dy - lastSoftDropY > cellSize {
            lastSoftDropY = dy
            softDropAction()
        }
    }

    private func handleDragEnded(_ value: DragGesture.Value) {
        defer {
            dragStartCol = nil
            lastSoftDropY = 0
        }
        let dy = value.translation.height
        let dx = abs(value.translation.width)
        // Quick downward swipe = hard drop
        if dy > 80 && dx < 60 && abs(value.predictedEndTranslation.height - dy) > 30 {
            Haptic.medium()
            hardDropAction()
        }
    }

    // MARK: Particle burst on clear

    private func spawnClearBurstsIfNeeded(board: [[BoardCell]]) {
        var bursts: [ClearBurst] = []
        for r in 0..<DrOBrienGame.rows {
            for c in 0..<DrOBrienGame.cols {
                let cell = board[r][c]
                if cell.clearing {
                    let center = CGPoint(
                        x: CGFloat(c) * cellSize + cellSize / 2,
                        y: CGFloat(r) * cellSize + cellSize / 2
                    )
                    bursts.append(ClearBurst(
                        id: UUID(),
                        center: center,
                        color: cell.color,
                        cellSize: cellSize
                    ))
                }
            }
        }
        if !bursts.isEmpty {
            for b in bursts { onClearBurst(b) }
            Haptic.medium()
        }
    }
}

// MARK: - Pill Cell View
// Renders a single pill cell. The corner radii bow inward on whichever side
// the cell connects to its partner so two halves read as one capsule.

private struct PillCellView: View {
    let color: CapsuleColor
    let connection: CellConnection
    let size: CGFloat
    let clearing: Bool

    var body: some View {
        let radii = cornerRadii()
        let inset: CGFloat = size * 0.07

        ZStack {
            // Soft outer glow when active or clearing
            UnevenRoundedRectangle(
                topLeadingRadius: radii.tl,
                bottomLeadingRadius: radii.bl,
                bottomTrailingRadius: radii.br,
                topTrailingRadius: radii.tr
            )
            .fill(color.glowColor.opacity(0.35))
            .blur(radius: 6)
            .frame(width: size - inset * 2, height: size - inset * 2)
            .scaleEffect(clearing ? 1.5 : 1)
            .opacity(clearing ? 0 : (color == .amber ? 0.5 : 0.4))

            // Body
            UnevenRoundedRectangle(
                topLeadingRadius: radii.tl,
                bottomLeadingRadius: radii.bl,
                bottomTrailingRadius: radii.br,
                topTrailingRadius: radii.tr
            )
            .fill(
                LinearGradient(
                    colors: [color.color.opacity(0.95), color.darkColor],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: size - inset * 2, height: size - inset * 2)

            // Inner highlight
            UnevenRoundedRectangle(
                topLeadingRadius: radii.tl * 0.5,
                bottomLeadingRadius: radii.bl * 0.4,
                bottomTrailingRadius: radii.br * 0.4,
                topTrailingRadius: radii.tr * 0.5
            )
            .stroke(Color.white.opacity(0.18), lineWidth: 1)
            .frame(width: size * 0.78, height: size * 0.78)

            // Sheen
            highlight()
                .frame(width: size * 0.42, height: size * 0.18)
                .offset(x: -size * 0.12, y: -size * 0.18)
        }
        .frame(width: size, height: size)
        .opacity(clearing ? 0 : 1)
        .scaleEffect(clearing ? 0.6 : 1)
        .animation(.easeOut(duration: 0.32), value: clearing)
    }

    private func highlight() -> some View {
        Capsule()
            .fill(Color.white.opacity(0.30))
            .blur(radius: 1.4)
    }

    private struct Radii {
        let tl: CGFloat
        let tr: CGFloat
        let bl: CGFloat
        let br: CGFloat
    }

    private func cornerRadii() -> Radii {
        let big = size * 0.40
        let small = size * 0.10
        var tl = big, tr = big, bl = big, br = big
        switch connection {
        case .up:    tl = small; tr = small
        case .down:  bl = small; br = small
        case .left:  tl = small; bl = small
        case .right: tr = small; br = small
        case .none:  break
        }
        return Radii(tl: tl, tr: tr, bl: bl, br: br)
    }
}

// MARK: - Virus View
// Cute glowing micro-organism. Subtle bobbing keeps the board alive.

private struct VirusView: View {
    let color: CapsuleColor
    let size: CGFloat

    @State private var phase: CGFloat = 0
    @State private var pulse: CGFloat = 0

    var body: some View {
        ZStack {
            // Halo
            Circle()
                .fill(color.glowColor.opacity(0.35))
                .blur(radius: 5)
                .frame(width: size * 0.92, height: size * 0.92)
                .scaleEffect(1 + pulse * 0.06)

            // Body
            Circle()
                .fill(
                    RadialGradient(
                        colors: [color.glowColor, color.color, color.darkColor],
                        center: .topLeading,
                        startRadius: 0,
                        endRadius: size * 0.55
                    )
                )
                .frame(width: size * 0.74, height: size * 0.74)
                .overlay(
                    Circle()
                        .stroke(Color.white.opacity(0.30), lineWidth: 0.8)
                )

            // Antennae
            ForEach(0..<3, id: \.self) { i in
                let angle = -(.pi / 2) + CGFloat(i - 1) * 0.55
                let len = size * 0.18
                Path { p in
                    p.move(to: CGPoint(x: 0, y: 0))
                    p.addLine(to: CGPoint(
                        x: cos(angle) * len,
                        y: sin(angle) * len + sin(phase + CGFloat(i)) * 1.2
                    ))
                }
                .stroke(color.glowColor.opacity(0.85), lineWidth: 1.2)
                .offset(y: -size * 0.34)
            }

            // Eyes
            HStack(spacing: size * 0.13) {
                eye()
                eye()
            }
            .offset(y: -size * 0.04)

            // Mouth
            Path { p in
                p.move(to: CGPoint(x: -size * 0.13, y: size * 0.10))
                p.addQuadCurve(
                    to: CGPoint(x: size * 0.13, y: size * 0.10),
                    control: CGPoint(x: 0, y: size * 0.20 + sin(phase * 2) * 1.5)
                )
            }
            .stroke(Color.white.opacity(0.85), lineWidth: 1.4)
        }
        .frame(width: size, height: size)
        .offset(y: sin(phase) * size * 0.04)
        .onAppear {
            withAnimation(.linear(duration: 2.4).repeatForever(autoreverses: false)) {
                phase = .pi * 2
            }
            withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                pulse = 1
            }
        }
    }

    private func eye() -> some View {
        ZStack {
            Circle().fill(Color.white).frame(width: size * 0.14, height: size * 0.14)
            Circle().fill(Color.black).frame(width: size * 0.06, height: size * 0.06)
                .offset(x: size * 0.02, y: size * 0.01)
        }
    }
}

// MARK: - Star Field

private struct StarSpec: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let r: CGFloat
    let intensity: Double
    let twinkleSpeed: Double
    let twinklePhase: Double
}

private struct StarFieldView: View {
    let stars: [StarSpec]

    var body: some View {
        TimelineView(.animation(minimumInterval: 0.05)) { context in
            Canvas { ctx, size in
                let now = context.date.timeIntervalSinceReferenceDate
                for s in stars {
                    let alpha = s.intensity *
                        (0.55 + 0.45 * (sin(now * s.twinkleSpeed + s.twinklePhase) * 0.5 + 0.5))
                    let rect = CGRect(
                        x: s.x * size.width - s.r,
                        y: s.y * size.height - s.r,
                        width: s.r * 2,
                        height: s.r * 2
                    )
                    ctx.fill(Path(ellipseIn: rect), with: .color(.white.opacity(alpha)))
                }
            }
        }
    }

    static func makeStars(count: Int) -> [StarSpec] {
        (0..<count).map { _ in
            StarSpec(
                x: .random(in: 0...1),
                y: .random(in: 0...1),
                r: .random(in: 0.4...1.4),
                intensity: .random(in: 0.25...0.75),
                twinkleSpeed: .random(in: 0.6...2.4),
                twinklePhase: .random(in: 0...(.pi * 2))
            )
        }
    }
}

// MARK: - Particle Burst on Clear

struct ClearBurst: Identifiable, Equatable {
    let id: UUID
    let center: CGPoint
    let color: CapsuleColor
    let cellSize: CGFloat
}

private struct ParticleBurstView: View {
    let burst: ClearBurst
    let onDone: () -> Void

    @State private var t: CGFloat = 0
    private let particleCount = 8
    private let duration: TimeInterval = 0.55

    var body: some View {
        Canvas { ctx, size in
            let progress = t
            let radius = burst.cellSize * (0.2 + progress * 0.9)
            let alpha = 1.0 - progress
            let dotR = burst.cellSize * 0.10 * (1.0 - progress * 0.5)

            for i in 0..<particleCount {
                let angle = CGFloat(i) * (.pi * 2) / CGFloat(particleCount) + 0.2
                let cx = burst.center.x + cos(angle) * radius
                let cy = burst.center.y + sin(angle) * radius
                let rect = CGRect(
                    x: cx - dotR,
                    y: cy - dotR,
                    width: dotR * 2,
                    height: dotR * 2
                )
                ctx.fill(Path(ellipseIn: rect), with: .color(burst.color.glowColor.opacity(alpha)))
            }

            // Center flash
            let flashR = burst.cellSize * 0.55 * (1.0 - progress)
            let flashRect = CGRect(
                x: burst.center.x - flashR,
                y: burst.center.y - flashR,
                width: flashR * 2,
                height: flashR * 2
            )
            ctx.fill(
                Path(ellipseIn: flashRect),
                with: .color(burst.color.glowColor.opacity(alpha * 0.55))
            )
        }
        .allowsHitTesting(false)
        .onAppear {
            withAnimation(.easeOut(duration: duration)) { t = 1 }
            DispatchQueue.main.asyncAfter(deadline: .now() + duration + 0.05) {
                onDone()
            }
        }
    }
}

// MARK: - Chain Burst Overlay

private struct ChainBurstOverlay: View {
    let chain: Int
    let bonus: Int

    @State private var visible = false

    var body: some View {
        VStack(spacing: 4) {
            Text("CHAIN ×\(chain)")
                .font(.system(size: 38, weight: .heavy, design: .rounded))
                .tracking(4)
                .foregroundColor(LCARS.gold)
            Text("+\(bonus)")
                .font(.system(size: 22, weight: .heavy, design: .rounded))
                .monospacedDigit()
                .foregroundColor(LCARS.salmon)
        }
        .padding(.horizontal, 28)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(LCARS.panel.opacity(0.85))
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(LCARS.gold.opacity(0.6), lineWidth: 2)
                )
        )
        .opacity(visible ? 1 : 0)
        .scaleEffect(visible ? 1 : 0.8)
        .onChange(of: chain) { _, newValue in
            guard newValue >= 2 else { return }
            withAnimation(.spring(response: 0.3, dampingFraction: 0.55)) {
                visible = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.85) {
                withAnimation(.easeOut(duration: 0.3)) {
                    visible = false
                }
            }
        }
        .allowsHitTesting(false)
    }
}

// MARK: - Chief O'Brien Pixel Sprite
// 12×20 pixel grid at 4 pts/pixel → 48×80 pts.
// Two frames (eyes open / closed) for blink. Gentle vertical bob.

private struct ChiefOBrienSprite: View {
    private let pixelSize: CGFloat = 4

    @State private var blinking = false
    @State private var bobY: CGFloat = 0

    private static let palette: [Character: (CGFloat, CGFloat, CGFloat)] = [
        "H": (0.24, 0.13, 0.07),   // dark hair
        "S": (0.95, 0.76, 0.62),   // skin
        "s": (0.78, 0.58, 0.45),   // skin shadow
        "E": (0.12, 0.06, 0.02),   // eye pupil
        "-": (0.62, 0.42, 0.32),   // eyelid (blink)
        "m": (0.72, 0.35, 0.35),   // mouth
        "R": (0.76, 0.22, 0.16),   // red collar band
        "G": (0.87, 0.65, 0.20),   // ops gold uniform
        "g": (0.58, 0.40, 0.08),   // gold shadow
        "B": (0.12, 0.12, 0.16),   // black yoke/pants
        "b": (0.22, 0.22, 0.30),   // dark uniform edge
        "P": (0.96, 0.82, 0.28),   // comm badge pip
    ]

    // Each row is exactly 12 characters
    private static let openFrame: [String] = [
        "....HHHHHH..",  //  0 hair top
        "...HHHHHHHH.",  //  1 hair crown
        "..HSSSSSSSsH",  //  2 head
        "..HSSSSSSSsH",  //  3 forehead
        "...SEsSSEss.",  //  4 eyes open
        "...SSSSSSss.",  //  5 nose area
        "....SSmSSS..",  //  6 slight smile
        "....ssSSss..",  //  7 chin
        "..RRRRRRRR..",  //  8 red collar ring
        "BBGGGGGGGGGB",  //  9 shoulders
        "BGgGGGGGGgGB",  // 10 chest
        "BGGPGGGgGGGB",  // 11 comm badge
        "BGgGGGGGGgGB",  // 12 mid-torso
        ".BgGGGGGGgB.",  // 13
        ".BgGGGgGGgB.",  // 14 waist
        ".BgGGGGGGgB.",  // 15
        "..gGGgGGGg..",  // 16 lower
        "..BBB.BBB...",  // 17 legs
        "..BBB.BBB...",  // 18
        "..bBb.bBb...",  // 19 boots
    ]

    private static let blinkFrame: [String] = [
        "....HHHHHH..",
        "...HHHHHHHH.",
        "..HSSSSSSSsH",
        "..HSSSSSSSsH",
        "...S-sSSs-s.",  //  4 eyes closed
        "...SSSSSSss.",
        "....SSmSSS..",
        "....ssSSss..",
        "..RRRRRRRR..",
        "BBGGGGGGGGGB",
        "BGgGGGGGGgGB",
        "BGGPGGGgGGGB",
        "BGgGGGGGGgGB",
        ".BgGGGGGGgB.",
        ".BgGGGgGGgB.",
        ".BgGGGGGGgB.",
        "..gGGgGGGg..",
        "..BBB.BBB...",
        "..BBB.BBB...",
        "..bBb.bBb...",
    ]

    var body: some View {
        let pixels = blinking ? Self.blinkFrame : Self.openFrame
        Canvas { ctx, _ in
            for (r, row) in pixels.enumerated() {
                for (c, ch) in row.enumerated() {
                    guard ch != ".", let rgb = Self.palette[ch] else { continue }
                    let rect = CGRect(
                        x: CGFloat(c) * pixelSize,
                        y: CGFloat(r) * pixelSize,
                        width: pixelSize,
                        height: pixelSize
                    )
                    ctx.fill(Path(rect), with: .color(Color(red: rgb.0, green: rgb.1, blue: rgb.2)))
                }
            }
        }
        .frame(width: 12 * pixelSize, height: 20 * pixelSize)
        .offset(y: bobY)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                bobY = -4
            }
            scheduleBlink()
        }
    }

    private func scheduleBlink() {
        let delay = Double.random(in: 2.5...5.0)
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            blinking = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.13) {
                blinking = false
                scheduleBlink()
            }
        }
    }
}

// MARK: - Haptic helper

private enum Haptic {
    static func light() {
        let g = UIImpactFeedbackGenerator(style: .light)
        g.prepare()
        g.impactOccurred()
    }
    static func medium() {
        let g = UIImpactFeedbackGenerator(style: .medium)
        g.prepare()
        g.impactOccurred()
    }
    static func heavy() {
        let g = UIImpactFeedbackGenerator(style: .heavy)
        g.prepare()
        g.impactOccurred()
    }
    static func success() {
        let g = UINotificationFeedbackGenerator()
        g.prepare()
        g.notificationOccurred(.success)
    }
}

// MARK: - Preview

#Preview("Dr. O'Brien — Sickbay") {
    DrOBrienView(highScore: 4200) { _ in }
        .frame(width: 1133, height: 744)
        .preferredColorScheme(.dark)
}

#endif
