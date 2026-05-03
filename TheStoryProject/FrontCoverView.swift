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

            // Full-bleed illustration (porch scene, warmAmber palette)
            CoverIllustration()
                .opacity(0.78)

            // Subtle vignette over the illustration
            RadialGradient(
                colors: [.clear, coverDark.opacity(0.65)],
                center: .center,
                startRadius: min(w, h) * 0.28,
                endRadius: min(w, h) * 0.72
            )

            // ── Title ──────────────────────────────────────────────
            VStack(spacing: 0) {
                titleBlock
                    .frame(maxWidth: .infinity)
                    .padding(.top, 54)
                    .padding(.horizontal, 40)

                Spacer()

                bottomBlock(w: w)
                    .padding(.bottom, 44)
                    .padding(.horizontal, 40)
            }

            // ── Polaroid + tape (upper left) ───────────────────────
            CoverPolaroid()
                .padding(.top, 100)
                .padding(.leading, 40)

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

    // MARK: - Title Block

    private var titleBlock: some View {
        VStack(spacing: 10) {
            Text("The Story")
                .font(.system(size: 44, weight: .light, design: .serif))
                .italic()
                .foregroundColor(creamText)
                .shadow(color: coverDark.opacity(0.9), radius: 8, x: 0, y: 3)

            Text("of Us")
                .font(.system(size: 52, weight: .semibold, design: .serif))
                .foregroundColor(goldFoil)
                .shadow(color: coverDark.opacity(0.9), radius: 10, x: 0, y: 4)

            // Thin gold rule
            Rectangle()
                .fill(goldSoft.opacity(0.6))
                .frame(width: 120, height: 0.8)
                .padding(.top, 6)
        }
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

// MARK: - Cover Illustration
// Canvas-drawn amber porch silhouette — two figures, warm glow, small dog.
// Intentionally painterly and slightly abstract; the PorchScene PNG will
// replace this once it's adapted for portrait aspect ratio.

private struct CoverIllustration: View {
    var body: some View {
        Canvas { ctx, size in
            let w = size.width
            let h = size.height

            // Sky gradient (warm amber dusk)
            let skyRect = CGRect(x: 0, y: 0, width: w, height: h * 0.68)
            ctx.fill(Path(skyRect), with: .color(Color(red: 0.18, green: 0.09, blue: 0.02)))

            // Warm glow — porch light source, upper center
            let glowCenter = CGPoint(x: w * 0.52, y: h * 0.34)
            for (radius, opacity) in [(260.0, 0.06), (180.0, 0.10), (100.0, 0.16), (48.0, 0.28)] {
                var glow = Path()
                glow.addEllipse(in: CGRect(
                    x: glowCenter.x - radius, y: glowCenter.y - radius * 0.6,
                    width: radius * 2, height: radius * 1.2
                ))
                ctx.fill(glow, with: .color(Color(red: 1.0, green: 0.65, blue: 0.20).opacity(opacity)))
            }

            // Ground / porch floor
            var floor = Path()
            floor.move(to: CGPoint(x: 0, y: h * 0.66))
            floor.addLine(to: CGPoint(x: w, y: h * 0.66))
            floor.addLine(to: CGPoint(x: w, y: h))
            floor.addLine(to: CGPoint(x: 0, y: h))
            floor.closeSubpath()
            ctx.fill(floor, with: .color(Color(red: 0.10, green: 0.06, blue: 0.02)))

            // Figure A (left, slightly taller)
            drawFigure(ctx: ctx, cx: w * 0.44, baseY: h * 0.66, height: h * 0.22, width: 18)
            // Figure B (right)
            drawFigure(ctx: ctx, cx: w * 0.56, baseY: h * 0.66, height: h * 0.20, width: 16)

            // Cigarette glow — Figure A
            var cig = Path()
            cig.addEllipse(in: CGRect(x: w * 0.454, y: h * 0.445, width: 8, height: 4))
            ctx.fill(cig, with: .color(Color(red: 1.0, green: 0.50, blue: 0.10).opacity(0.85)))

            // Small dog silhouette at feet
            drawDog(ctx: ctx, cx: w * 0.50, baseY: h * 0.66, size: 22)

            // Railing / porch rail
            var rail = Path()
            rail.move(to: CGPoint(x: 0, y: h * 0.68))
            rail.addLine(to: CGPoint(x: w, y: h * 0.68))
            ctx.stroke(rail, with: .color(Color(red: 0.28, green: 0.18, blue: 0.07).opacity(0.7)), lineWidth: 3)

            // Stars — sparse, subtle
            let stars: [(Double, Double)] = [
                (0.08, 0.08), (0.18, 0.15), (0.32, 0.05), (0.68, 0.12),
                (0.78, 0.06), (0.88, 0.18), (0.92, 0.09), (0.62, 0.22),
            ]
            for (sx, sy) in stars {
                var star = Path()
                star.addEllipse(in: CGRect(x: w*sx-1.5, y: h*sy-1.5, width: 3, height: 3))
                ctx.fill(star, with: .color(Color.white.opacity(0.35)))
            }
        }
    }

    private func drawFigure(ctx: GraphicsContext, cx: Double, baseY: Double,
                            height: Double, width: Double) {
        let color = Color(red: 0.08, green: 0.05, blue: 0.02)
        // Body
        var body = Path()
        body.addRoundedRect(
            in: CGRect(x: cx - width/2, y: baseY - height, width: width, height: height * 0.72),
            cornerSize: CGSize(width: 5, height: 5)
        )
        ctx.fill(body, with: .color(color))
        // Head
        var head = Path()
        let hr = width * 0.52
        head.addEllipse(in: CGRect(
            x: cx - hr, y: baseY - height - hr * 1.8,
            width: hr * 2, height: hr * 2
        ))
        ctx.fill(head, with: .color(color))
    }

    private func drawDog(ctx: GraphicsContext, cx: Double, baseY: Double, size: Double) {
        let color = Color(red: 0.05, green: 0.03, blue: 0.01)
        // Body
        var body = Path()
        body.addEllipse(in: CGRect(x: cx - size/2, y: baseY - size * 0.55, width: size, height: size * 0.55))
        ctx.fill(body, with: .color(color))
        // Head
        var head = Path()
        head.addEllipse(in: CGRect(x: cx + size * 0.25, y: baseY - size * 0.72, width: size * 0.44, height: size * 0.40))
        ctx.fill(head, with: .color(color))
        // Tail
        var tail = Path()
        tail.move(to: CGPoint(x: cx - size * 0.48, y: baseY - size * 0.28))
        tail.addQuadCurve(
            to: CGPoint(x: cx - size * 0.68, y: baseY - size * 0.60),
            control: CGPoint(x: cx - size * 0.78, y: baseY - size * 0.30)
        )
        ctx.stroke(tail, with: .color(color), lineWidth: 4)
    }
}

// MARK: - Cover Polaroid
// Small polaroid taped with a masking-tape strip — scrapbook feel from
// Concept C. Uses the PorchPhoto asset (node 0 hidden photo) as the image.

private struct CoverPolaroid: View {
    var body: some View {
        ZStack(alignment: .top) {
            // Masking tape strip (slightly skewed)
            RoundedRectangle(cornerRadius: 2)
                .fill(Color(red: 0.92, green: 0.88, blue: 0.76).opacity(0.72))
                .frame(width: 60, height: 14)
                .rotationEffect(.degrees(-4))
                .offset(y: -6)
                .zIndex(1)

            // Polaroid card — uses the porch illustration (PorchScene) so
            // the cover photo matches the title vibe. PorchPhoto is the
            // cigarette-pack reveal inside the book; do NOT use it here.
            VStack(spacing: 0) {
                Group {
                    if UIImage(named: "PorchScene") != nil {
                        Image("PorchScene")
                            .resizable()
                            .scaledToFill()
                    } else {
                        Rectangle()
                            .fill(Color(red: 0.22, green: 0.14, blue: 0.06))
                            .overlay(
                                Text("[ photo ]")
                                    .font(.system(size: 9, weight: .light, design: .serif))
                                    .foregroundColor(Color(red: 0.55, green: 0.42, blue: 0.28).opacity(0.6))
                            )
                    }
                }
                .frame(width: 90, height: 90)
                .clipped()

                Text("the porch")
                    .font(.system(size: 9, weight: .regular, design: .serif))
                    .italic()
                    .foregroundColor(Color(red: 0.28, green: 0.22, blue: 0.14))
                    .frame(width: 90, height: 24)
            }
            .padding(.horizontal, 6)
            .padding(.top, 6)
            .padding(.bottom, 2)
            .background(Color(red: 0.97, green: 0.95, blue: 0.88))
            .overlay(Rectangle().strokeBorder(Color.black.opacity(0.08), lineWidth: 0.5))
            .shadow(color: .black.opacity(0.35), radius: 6, x: 2, y: 4)
            .rotationEffect(.degrees(-5))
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
