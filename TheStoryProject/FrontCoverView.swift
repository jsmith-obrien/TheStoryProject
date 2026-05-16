#if canImport(UIKit)
import SwiftUI

// MARK: - Front Cover View
// Portrait-locked book cover. Concept B+C blend from COVERS_PLAN §11:
//   - Full-bleed warm illustration (porch scene as the visual anchor)
//   - Small polaroid taped to upper left with masking-tape strip
//   - Hand-lettered serif title across the top
//   - Gold "for Elise" dedication near the bottom
//   - Thin spine strip on the leading (left) edge
//   - Ribbon bookmark in the lower-right corner after first completion
//
// Tap anywhere on the cover to open the book:
//   1. Cover lifts from the spine (3D Y-axis rotation, ~0.65 s)
//   2. Halfway through, AppState fires the landscape orientation request
//   3. BookView swaps in after the animation

struct FrontCoverView: View {
    @EnvironmentObject var appState: AppState

    @State private var coverRotation: Double = 0
    @State private var coverOpacity: Double = 1
    @State private var isOpening = false

    // Warm amber cover palette — deeper/richer than the spreads,
    // feels like a real cloth-bound book.
    private let coverDark   = Color(red: 0.12, green: 0.07, blue: 0.02)
    private let coverMid    = Color(red: 0.20, green: 0.12, blue: 0.04)
    private let goldFoil    = Color(red: 0.88, green: 0.70, blue: 0.32)
    private let goldSoft    = Color(red: 0.76, green: 0.58, blue: 0.24)
    private let creamText   = Color(red: 1.00, green: 0.93, blue: 0.78)

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                // ── Spine strip (leading edge) ──────────────────────────
                SpineStrip(height: geo.size.height, goldFoil: goldFoil)
                    .frame(width: 28)

                // ── Main cover body ─────────────────────────────────────
                HStack(spacing: 0) {
                    Spacer().frame(width: 28)   // clear of spine
                    coverBody(geo: geo)
                }
            }
            .background(coverDark)
            // 3D book-open: rotate around the spine (leading edge)
            .rotation3DEffect(
                .degrees(coverRotation),
                axis: (x: 0, y: 1, z: 0),
                anchor: .leading,
                anchorZ: 0,
                perspective: 0.45
            )
            .opacity(coverOpacity)
        }
        .ignoresSafeArea()
        .onTapGesture { openBook() }
        .disabled(isOpening)
        .onAppear {
            // Reset cover animation state for re-entry from back cover.
            coverRotation = 0
            coverOpacity = 1
            isOpening = false
        }
    }

    // MARK: - Cover Body

    @ViewBuilder
    private func coverBody(geo: GeometryProxy) -> some View {
        let w = geo.size.width - 28
        let h = geo.size.height

        ZStack(alignment: .topLeading) {
            // Background gradient — deep amber, slightly lighter center
            LinearGradient(
                colors: [coverDark, coverMid, coverDark],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // Full-bleed cover photo — landscape image scaled to fill portrait frame,
            // couple naturally centered in the lower half.
            Image("FrontCoverPhoto")
                .resizable()
                .scaledToFill()
                .frame(width: w, height: h)
                .clipped()

            // Subtle vignette over the illustration
            RadialGradient(
                colors: [.clear, coverDark.opacity(0.65)],
                center: .center,
                startRadius: min(w, h) * 0.28,
                endRadius: min(w, h) * 0.72
            )

            // ── Dedication + byline ───────────────────────────────
            VStack(spacing: 0) {
                Spacer()

                bottomBlock(w: w)
                    .padding(.bottom, 44)
                    .padding(.horizontal, 40)
            }

            // ── Ribbon bookmark (post-completion only) ─────────────
            if appState.backCoverReached {
                RibbonBookmark(goldFoil: goldFoil)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                    .padding(.trailing, 20)
            }
        }
        .frame(width: w, height: h)
        .clipped()
    }

    // MARK: - Bottom Block (dedication + byline)

    private func bottomBlock(w: CGFloat) -> some View {
        VStack(spacing: 14) {
            Rectangle()
                .fill(goldSoft.opacity(0.45))
                .frame(width: 80, height: 0.6)

            Text("for Elise")
                .font(.system(size: 18, weight: .light, design: .serif))
                .italic()
                .tracking(1.5)
                .foregroundColor(goldFoil.opacity(0.92))

            Text("joshua o'brien")
                .font(.system(size: 11, weight: .regular, design: .serif))
                .tracking(3)
                .foregroundColor(creamText.opacity(0.50))
        }
    }

    // MARK: - Open Animation

    private func openBook() {
        guard !isOpening else { return }
        isOpening = true

        // Stage 1: cover lifts from spine (0 → -90°)
        withAnimation(.easeInOut(duration: 0.65)) {
            coverRotation = -90
        }

        // Stage 2: at the midpoint, request landscape orientation
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.30) {
            appState.openBook()     // swap currentScreen to .book
        }

        // Stage 3: fade cover out as book fades in (AppState.bookIsOpen = true after 0.45 s)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.40) {
            withAnimation(.easeIn(duration: 0.20)) {
                coverOpacity = 0
            }
        }
    }
}

// MARK: - Spine Strip

private struct SpineStrip: View {
    let height: CGFloat
    let goldFoil: Color

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.18, green: 0.10, blue: 0.03),
                    Color(red: 0.10, green: 0.06, blue: 0.01),
                ],
                startPoint: .leading, endPoint: .trailing
            )

            Text("the story of us  ·  o'brien")
                .font(.system(size: 7, weight: .regular, design: .serif))
                .tracking(2.2)
                .foregroundColor(goldFoil.opacity(0.65))
                .rotationEffect(.degrees(-90))
                .fixedSize()
                .frame(width: height, height: 28)
        }
    }
}

// MARK: - Ribbon Bookmark
// Appears in the lower-right corner after Elise reads through to the
// back cover. Signals "you've been here before."

private struct RibbonBookmark: View {
    let goldFoil: Color

    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [goldFoil, goldFoil.opacity(0.65)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: 18, height: 52)

            // Pointed bottom
            Path { p in
                p.move(to: .zero)
                p.addLine(to: CGPoint(x: 18, y: 0))
                p.addLine(to: CGPoint(x: 9, y: 14))
                p.closeSubpath()
            }
            .fill(goldFoil.opacity(0.65))
            .frame(width: 18, height: 14)
        }
        .shadow(color: .black.opacity(0.35), radius: 4, x: 1, y: 2)
    }
}

// MARK: - Preview

#Preview("Front Cover") {
    FrontCoverView()
        .environmentObject(AppState())
        .frame(width: 744, height: 1024)
}
#endif
