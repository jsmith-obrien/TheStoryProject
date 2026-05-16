#if canImport(UIKit)
import SwiftUI

// MARK: - Back Cover View
// PORTRAIT-locked. Reached after the page-curl past spread 15 hits the
// end-of-book sentinel (BookView.swift). At that point AppState rotates
// the device to portrait and swaps the root view to this.
//
// Three hidden links (COVERS_PLAN §6):
//   barcode      → Dr. O'Brien (Sickbay) — pill-drop game for Elise
//   ISBN         → secret final note (stub)
//   author photo → voice memo (stub)
//
// Top-right "X" → AppState.returnToFrontCover() (no rotation, both portrait).
// Top-left "↺ open the book again" → AppState.reopenBook() (rotates back to
// landscape and re-enters the book at spread 0).

struct BackCoverView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var discovery: DiscoveryState

    @State private var activeLink: HiddenLink? = nil

    enum HiddenLink: Identifiable {
        case drOBrien, secretNote, voiceMemo
        var id: Int { switch self { case .drOBrien: 0; case .secretNote: 1; case .voiceMemo: 2 } }
    }

    // Aged-paper palette
    private let paper     = Color(red: 0.95, green: 0.91, blue: 0.82)
    private let paperDeep = Color(red: 0.88, green: 0.83, blue: 0.72)
    private let ink       = Color(red: 0.13, green: 0.10, blue: 0.07)
    private let inkMuted  = Color(red: 0.42, green: 0.34, blue: 0.24)
    private let inkFaint  = Color(red: 0.60, green: 0.50, blue: 0.38)
    private let goldFoil  = Color(red: 0.76, green: 0.58, blue: 0.24)

    var body: some View {
        ZStack {
            paper.ignoresSafeArea()
            paperTexture

            VStack(spacing: 0) {
                topBar
                    .padding(.top, 24)
                    .padding(.horizontal, 24)

                authorBlock
                    .padding(.top, 28)

                blurbsBlock
                    .padding(.top, 32)
                    .padding(.horizontal, 44)

                Spacer()

                Divider()
                    .background(inkFaint.opacity(0.4))
                    .padding(.horizontal, 60)
                    .padding(.bottom, 18)

                bottomMatter
                    .padding(.horizontal, 28)
                    .padding(.bottom, 36)
            }
        }
        .ignoresSafeArea()
        .fullScreenCover(item: $activeLink) { link in
            switch link {
            case .drOBrien:
                DrOBrienView(highScore: discovery.drOBrienHighScore) { score in
                    discovery.updateDrOBrienHighScore(score)
                    discovery.markHiddenLinkFound("barcode")
                    activeLink = nil
                }
            case .secretNote:
                SecretNoteView {
                    discovery.markHiddenLinkFound("isbn")
                    activeLink = nil
                }
            case .voiceMemo:
                VoiceMemoStubView {
                    discovery.markHiddenLinkFound("authorPhoto")
                    activeLink = nil
                }
            }
        }
    }

    // MARK: - Top Bar (open-again, close)

    private var topBar: some View {
        HStack {
            // Reopen the book — left side
            Button { appState.reopenBook() } label: {
                HStack(spacing: 6) {
                    Image(systemName: "arrow.uturn.backward")
                        .font(.system(size: 11, weight: .medium))
                    Text("open again")
                        .font(.system(size: 11, weight: .regular, design: .serif))
                        .italic()
                }
                .foregroundColor(inkMuted)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .strokeBorder(inkFaint.opacity(0.4), lineWidth: 0.5)
                )
            }
            .buttonStyle(.plain)

            Spacer()

            // Close to front cover — right side
            Button { appState.returnToFrontCover() } label: {
                ZStack {
                    Circle()
                        .fill(paper.opacity(0.8))
                        .overlay(Circle().strokeBorder(inkFaint.opacity(0.4), lineWidth: 0.5))
                        .frame(width: 34, height: 34)
                    Image(systemName: "xmark")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(inkMuted)
                }
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Author Block

    private var authorBlock: some View {
        VStack(spacing: 12) {
            authorPhoto

            VStack(spacing: 2) {
                Text("Joshua O'Brien")
                    .font(.system(size: 18, weight: .semibold, design: .serif))
                    .foregroundColor(ink)

                Text("lives in Saint Paul, Minnesota,")
                    .font(.system(size: 13, weight: .regular, design: .serif))
                    .foregroundColor(inkMuted)
                Text("with his wife Elise, two kids,")
                    .font(.system(size: 13, weight: .regular, design: .serif))
                    .foregroundColor(inkMuted)
                Text("one black dog, and a stack of")
                    .font(.system(size: 13, weight: .regular, design: .serif))
                    .foregroundColor(inkMuted)
                Text("Blu-rays he is slowly converting.")
                    .font(.system(size: 13, weight: .regular, design: .serif))
                    .foregroundColor(inkMuted)
            }
            .multilineTextAlignment(.center)
        }
    }

    // MARK: - Author Photo

    private var authorPhoto: some View {
        Button { tap(link: .voiceMemo) } label: {
            ZStack {
                if UIImage(named: "AuthorPhoto") != nil {
                    Image("AuthorPhoto")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 180, height: 210)
                        .clipped()
                } else {
                    Rectangle()
                        .fill(paperDeep)
                        .frame(width: 180, height: 210)
                        .overlay(
                            VStack(spacing: 8) {
                                Image(systemName: "person.fill")
                                    .font(.system(size: 48))
                                    .foregroundColor(inkFaint)
                                Text("[ author photo ]")
                                    .font(.system(size: 10, weight: .light, design: .serif))
                                    .foregroundColor(inkFaint)
                            }
                        )
                }
            }
            .padding(8)
            .padding(.bottom, 26)
            .background(Color.white.opacity(0.92))
            .overlay(Rectangle().strokeBorder(ink.opacity(0.10), lineWidth: 0.5))
            .shadow(color: .black.opacity(0.22), radius: 6, x: 1, y: 4)
            .rotationEffect(.degrees(-2))
            .overlay(alignment: .bottom) {
                Text("the author, probably")
                    .font(.system(size: 10, weight: .regular, design: .serif))
                    .italic()
                    .foregroundColor(inkMuted)
                    .padding(.bottom, 6)
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Blurbs Block

    private var blurbsBlock: some View {
        VStack(alignment: .leading, spacing: 18) {
            blurb(
                quote: "The most specific love story I've ever lived in.",
                attribution: "— Audrey, age 11",
                stars: 5
            )
            blurb(
                quote: "He kept the dog out of it. Mostly.",
                attribution: "— Miles, age 9",
                stars: nil
            )
            blurb(
                quote: "Woof.",
                attribution: "— The Dog",
                stars: nil
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func blurb(quote: String, attribution: String, stars: Int?) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            if let count = stars {
                HStack(spacing: 2) {
                    ForEach(0..<count, id: \.self) { _ in
                        Image(systemName: "star.fill")
                            .font(.system(size: 10))
                            .foregroundColor(goldFoil)
                    }
                }
            }
            Text("\u{201C}\(quote)\u{201D}")
                .font(.system(size: 15, weight: .regular, design: .serif))
                .italic()
                .foregroundColor(ink.opacity(0.90))
                .fixedSize(horizontal: false, vertical: true)
            Text(attribution)
                .font(.system(size: 12, weight: .regular, design: .serif))
                .foregroundColor(inkMuted)
        }
    }

    // MARK: - Bottom Matter (barcode + ISBN + copyright)

    private var bottomMatter: some View {
        VStack(spacing: 14) {
            HStack(alignment: .center, spacing: 24) {
                // Barcode → Dr. O'Brien (Sickbay)
                Button { tap(link: .drOBrien) } label: {
                    BarcodeView(found: discovery.hiddenLinksFound.contains("barcode"))
                }
                .buttonStyle(.plain)

                // ISBN → secret note
                Button { tap(link: .secretNote) } label: {
                    ISBNView(found: discovery.hiddenLinksFound.contains("isbn"))
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity)

            VStack(spacing: 3) {
                Text("© 2008–2026 Joshua O'Brien. All rights reserved.")
                    .font(.system(size: 9, weight: .regular, design: .serif))
                    .foregroundColor(inkFaint)
                Text("First edition. Printed in love.")
                    .font(.system(size: 9, weight: .regular, design: .serif))
                    .italic()
                    .foregroundColor(inkFaint)
            }
        }
    }

    // MARK: - Paper Texture

    private var paperTexture: some View {
        Canvas { ctx, size in
            for y in stride(from: 0.0, to: size.height, by: 4) {
                var line = Path()
                line.move(to: CGPoint(x: 0, y: y))
                line.addLine(to: CGPoint(x: size.width, y: y))
                ctx.stroke(line, with: .color(Color(red: 0.55, green: 0.44, blue: 0.30).opacity(0.04)), lineWidth: 0.5)
            }
        }
        .allowsHitTesting(false)
    }

    private func tap(link: HiddenLink) { activeLink = link }
}

// MARK: - Barcode

private struct BarcodeView: View {
    let found: Bool

    private let barMaxHeight: CGFloat = 56
    private let widths: [CGFloat] = [2,1,3,1,2,1,1,3,2,1,2,3,1,2,1,3,1,2,2,1,3,1,2,1]

    var body: some View {
        VStack(spacing: 4) {
            HStack(alignment: .bottom, spacing: 1.5) {
                ForEach(Array(widths.enumerated()), id: \.offset) { i, w in
                    let h = barMaxHeight * (i.isMultiple(of: 3) ? 1.0 : (i.isMultiple(of: 2) ? 0.82 : 0.65))
                    Rectangle()
                        .fill(Color(red: 0.08, green: 0.06, blue: 0.04))
                        .frame(width: w * 2, height: h)
                }
            }
            .frame(height: barMaxHeight)

            Text("978-US-2108")
                .font(.system(size: 8, weight: .regular, design: .monospaced))
                .foregroundColor(Color(red: 0.13, green: 0.10, blue: 0.07))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .strokeBorder(
                    found
                        ? Color(red: 0.76, green: 0.58, blue: 0.24).opacity(0.45)
                        : Color.clear,
                    lineWidth: 1
                )
        )
    }
}

// MARK: - ISBN

private struct ISBNView: View {
    let found: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("ISBN")
                .font(.system(size: 9, weight: .bold, design: .monospaced))
                .foregroundColor(Color(red: 0.13, green: 0.10, blue: 0.07))
            Text("978-LV-2108-001")
                .font(.system(size: 10, weight: .regular, design: .monospaced))
                .foregroundColor(Color(red: 0.13, green: 0.10, blue: 0.07))
        }
        .padding(8)
        .overlay(
            RoundedRectangle(cornerRadius: 3)
                .strokeBorder(
                    found
                        ? Color(red: 0.76, green: 0.58, blue: 0.24).opacity(0.45)
                        : Color(red: 0.13, green: 0.10, blue: 0.07).opacity(0.25),
                    lineWidth: 0.8
                )
        )
    }
}

// MARK: - Secret Note (stub)

struct SecretNoteView: View {
    let onClose: () -> Void

    private let paper     = Color(red: 0.97, green: 0.93, blue: 0.84)
    private let paperDeep = Color(red: 0.88, green: 0.83, blue: 0.72)
    private let ink       = Color(red: 0.13, green: 0.10, blue: 0.07)
    private let inkFaint  = Color(red: 0.60, green: 0.50, blue: 0.38)

    var body: some View {
        ZStack {
            paper.ignoresSafeArea()

            VStack(spacing: 32) {
                Text("a note")
                    .font(.system(size: 13, weight: .regular, design: .serif))
                    .tracking(4)
                    .foregroundColor(ink.opacity(0.45))

                photo

                VStack(spacing: 16) {
                    Text("17 is amazing, I hope for 70 more.")
                    Text("when ever this is over, we can be trees for awhile. I'll find you again.")
                }
                .font(.system(size: 18, weight: .regular, design: .serif))
                .foregroundColor(ink.opacity(0.85))
                .lineSpacing(7)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 56)

                Button("close") { onClose() }
                    .font(.system(size: 12, weight: .regular, design: .serif))
                    .foregroundColor(ink.opacity(0.5))
                    .padding(.top, 8)
            }
        }
    }

    private var photo: some View {
        ZStack {
            if UIImage(named: "HiddenBackCoverImage") != nil {
                Image("HiddenBackCoverImage")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 320)
            } else {
                Rectangle()
                    .fill(paperDeep)
                    .frame(width: 320, height: 240)
                    .overlay(
                        Text("[ photo ]")
                            .font(.system(size: 10, weight: .light, design: .serif))
                            .foregroundColor(inkFaint)
                    )
            }
        }
        .padding(8)
        .background(Color.white.opacity(0.92))
        .overlay(Rectangle().strokeBorder(ink.opacity(0.10), lineWidth: 0.5))
        .shadow(color: .black.opacity(0.22), radius: 6, x: 1, y: 4)
        .rotationEffect(.degrees(-2))
    }
}

// MARK: - Voice Memo (stub)

struct VoiceMemoStubView: View {
    let onClose: () -> Void

    private let paper = Color(red: 0.97, green: 0.93, blue: 0.84)
    private let ink   = Color(red: 0.13, green: 0.10, blue: 0.07)

    var body: some View {
        ZStack {
            paper.ignoresSafeArea()

            VStack(spacing: 28) {
                Image(systemName: "waveform.circle")
                    .font(.system(size: 64, weight: .ultraLight))
                    .foregroundColor(ink.opacity(0.35))

                Text("[ voice memo: Joshua reads the dedication ]")
                    .font(.system(size: 16, weight: .light, design: .serif))
                    .italic()
                    .foregroundColor(ink.opacity(0.55))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 60)

                Button("close") { onClose() }
                    .font(.system(size: 12, weight: .regular, design: .serif))
                    .foregroundColor(ink.opacity(0.5))
                    .padding(.top, 8)
            }
        }
    }
}

// MARK: - Preview

#Preview("Back Cover (portrait)") {
    BackCoverView()
        .environmentObject(AppState())
        .environmentObject(DiscoveryState())
        .frame(width: 744, height: 1024)
}

#endif
