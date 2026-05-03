import SwiftUI

// MARK: - Book Palette
// Warm, aged-paper tones shared across the book chrome.
// Per brief §10: warm, aged-paper palette — not stark white.

enum BookPalette {
    static let paper       = Color(red: 0.96, green: 0.93, blue: 0.86)
    static let paperDeep   = Color(red: 0.91, green: 0.86, blue: 0.76)
    static let ink         = Color(red: 0.13, green: 0.10, blue: 0.07)
    static let inkSoft     = Color(red: 0.26, green: 0.21, blue: 0.15)
    static let inkMuted    = Color(red: 0.48, green: 0.39, blue: 0.29)
    static let accent      = Color(red: 0.55, green: 0.32, blue: 0.18)
}

// MARK: - Book Title
// One place to change the running-head text that appears on every verso page.
private let bookTitle = "OUR STORY"

// MARK: - Spread Treatment
// Per-node visual treatment for the left-page illustration. To re-assign
// a node to a different treatment, edit its case here — nothing else.
// The treatments themselves are defined in separate views below.
private enum SpreadTreatment {
    case polaroid    // square, thick white bottom, tilted
    case snapshot    // hairline-bordered pasted photo, slight tilt
    case postcard    // landscape card with postmark, uppercased caption
    case formal      // dark frame + cream matte, no tilt
    case film35mm    // single 35mm frame: sprocket-hole strips top/bottom, edge print
}

private func treatment(for nodeId: Int) -> SpreadTreatment {
    switch nodeId {
    case 0:  return .film35mm   // The Porch
    case 1:  return .polaroid   // The House
    case 2:  return .film35mm   // The Kitchen
    case 3:  return .polaroid   // The Hallway
    case 4:  return .film35mm   // Shiki
    case 5:  return .postcard   // The Conversation
    case 6:  return .snapshot   // The Neighbor
    case 7:  return .polaroid   // The Gazebo
    case 8:  return .postcard   // The Walk Back
    case 9:  return .postcard   // The First House
    case 10: return .formal     // The Princess
    case 11: return .formal     // The Hard Chapter
    case 12: return .polaroid   // The Kids
    case 13: return .postcard   // Saint Paul
    case 14: return .polaroid   // Inverness
    case 15: return .formal     // The Ending
    default: return .snapshot
    }
}

// MARK: - Scene Asset Names
// Image-backed scenes (PNG assets) map node id → asset name so treatments
// that need a specific content mode (scaledToFill, clipped) can render the
// Image directly instead of going through SceneForNode (which hardcodes fit).
// Canvas-drawn scenes (10-15) aren't in this table; they fall back to the
// existing SceneForNode view inside any treatment that needs them.
private let sceneAssetNames: [Int: String] = [
    0: "PorchScene",     1: "HouseScene",    2: "KitchenScene",
    3: "HallwayScene",   4: "ShikiScene",    5: "ConversationScene",
    6: "NeighborScene",  7: "GazeboScene",   8: "PierWalkScene",
    9: "FirstHouseScene",
]

// MARK: - Jank (shared)
// Per-node deterministic variation shared by all tilted treatments. Same
// nodeId always produces the same tilt/scale — no jitter on redraw.
private let nodeTilts: [Double] = [
    -2.4, -1.8,  1.2, -3.1,  2.6, -0.9,  3.0, -2.2,
     1.7, -2.8,  0.4,  2.4, -1.5,  1.9, -3.3,  2.8,
]
private let nodeScales: [CGFloat] = [
    1.00, 1.04, 0.96, 1.02, 0.94, 1.05, 0.97, 1.01,
    0.93, 1.06, 0.99, 1.03, 0.95, 1.07, 0.98, 1.00,
]
private func jankTilt(for nodeId: Int) -> Double {
    nodeTilts[nodeId % nodeTilts.count]
}
private func jankScale(for nodeId: Int) -> CGFloat {
    nodeScales[nodeId % nodeScales.count]
}

// MARK: - Spread View
// One spread = one node. Left page illustration, right page text.
// Designed for iPad Mini landscape (~1133×744 pts); scales up cleanly.
//
// GeometryReader pins each page to exactly half the width. This is the
// anti-explosion guard: no matter what LeftPage contains (polaroid, fixed
// frames, rotation), it cannot push past its 50% share into RightPage.

struct SpreadView: View {
    let node: StoryNode

    var body: some View {
        GeometryReader { geo in
            let half = geo.size.width / 2
            ZStack {
                BookPalette.paper
                    .ignoresSafeArea()

                HStack(spacing: 0) {
                    LeftPage(node: node)
                        .frame(width: half, height: geo.size.height)
                    RightPage(node: node)
                        .frame(width: half, height: geo.size.height)
                }

                SpineShadow()
                    .allowsHitTesting(false)

                CornerVignettes()
                    .allowsHitTesting(false)

                // DEV: progress marker — remove before shipping
                if [0, 1, 2, 4, 6, 7, 8, 12, 13, 14].contains(node.id) {
                    VStack {
                        HStack {
                            Spacer()
                            Text("DONE")
                                .font(.system(size: 56, weight: .black, design: .rounded))
                                .foregroundColor(.red)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color.white.opacity(0.88))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.red, lineWidth: 4)
                                )
                                .rotationEffect(.degrees(-12))
                                .padding(.top, 32)
                                .padding(.trailing, 40)
                        }
                        Spacer()
                    }
                    .allowsHitTesting(false)
                }
            }
            .background(BookPalette.paperDeep.ignoresSafeArea())
        }
        // Auto-hide the iPad home indicator strip after brief inactivity.
        // Returns on first touch near the bottom of the screen — standard
        // iOS reading-app behavior.
        .persistentSystemOverlays(.hidden)
    }
}

// MARK: - Left Page (illustration)
// Scrapbook treatment per brief §10: illustration sits on the warm-paper
// page like a photograph pasted into a book. Aspect-ratio preserved —
// the panoramic scenes letterbox onto paper, no cropping, no stretching.
// Hairline ink border + subtle drop shadow give the "pasted photo" feel.

private struct LeftPage: View {
    let node: StoryNode

    var body: some View {
        ZStack {
            BookPalette.paper

            treatmentContent
        }
        .clipped()                              // hard guard: nothing exits the page
        .overlay(alignment: .topLeading) {
            RunningHead(text: bookTitle)
                .padding(.top, 28)
                .padding(.leading, 36)
        }
    }

    @ViewBuilder
    private var treatmentContent: some View {
        switch treatment(for: node.id) {
        case .polaroid:
            PolaroidCard(nodeId: node.id, caption: node.title)
        case .snapshot:
            SnapshotCard(nodeId: node.id)
        case .postcard:
            PostcardCard(nodeId: node.id, caption: node.title)
        case .formal:
            FormalFrame(nodeId: node.id, caption: node.title)
        case .film35mm:
            Film35mmCard(nodeId: node.id)
        }
    }
}

// MARK: - Scene Image
// Unified illustration source. Uses the raw Image asset (so we can pick
// .fit or .fill per treatment) for image-backed scenes, and falls back to
// SceneForNode for Canvas-drawn scenes that don't have a PNG.
private struct SceneImage: View {
    let nodeId: Int
    let contentMode: ContentMode

    var body: some View {
        if let name = sceneAssetNames[nodeId] {
            Image(name)
                .resizable()
                .aspectRatio(contentMode: contentMode)
        } else {
            SceneForNode(nodeId: nodeId)
        }
    }
}

// MARK: - Polaroid Treatment
// Square photo with a thick white bottom strip + caption, hairline border,
// shadow, tilted. Panorama is center-cropped (we lose the sides — tradeoff
// for the iconic polaroid silhouette). Fixed pixel dimensions so HStack
// layout stays predictable.
private struct PolaroidCard: View {
    let nodeId: Int
    let caption: String

    private let photoSide: CGFloat = 300
    private let cardPadding: CGFloat = 14
    private let captionHeight: CGFloat = 38

    var body: some View {
        VStack(spacing: 0) {
            SceneImage(nodeId: nodeId, contentMode: .fill)
                .frame(width: photoSide, height: photoSide)
                .clipped()

            Text(caption.lowercased())
                .font(.system(size: 13, weight: .regular, design: .serif))
                .italic()
                .foregroundColor(BookPalette.inkSoft.opacity(0.85))
                .frame(width: photoSide, height: captionHeight)
        }
        .padding(.horizontal, cardPadding)
        .padding(.top, cardPadding)
        .padding(.bottom, cardPadding + 4)
        .background(Color(red: 0.985, green: 0.975, blue: 0.95))
        .overlay(
            Rectangle()
                .strokeBorder(BookPalette.ink.opacity(0.08), lineWidth: 0.5)
        )
        .shadow(color: .black.opacity(0.22), radius: 10, x: 2, y: 6)
        .rotationEffect(.degrees(jankTilt(for: nodeId)))
        .scaleEffect(jankScale(for: nodeId))
    }
}

// MARK: - Snapshot Treatment
// A casual pasted-photo look — full panorama preserved (fit), hairline ink
// border + drop shadow, slight lived-in tilt. No caption strip; the chapter
// title on the right page handles the labeling.
private struct SnapshotCard: View {
    let nodeId: Int

    var body: some View {
        SceneImage(nodeId: nodeId, contentMode: .fit)
            .overlay(
                Rectangle()
                    .strokeBorder(BookPalette.ink.opacity(0.15), lineWidth: 0.5)
            )
            .shadow(color: .black.opacity(0.18), radius: 8, x: 0, y: 4)
            .padding(28)
            .rotationEffect(.degrees(jankTilt(for: nodeId) * 0.35))
            .scaleEffect(jankScale(for: nodeId))
    }
}

// MARK: - 35mm Film Treatment
// Single film frame between two sprocket-holed strips. Holes are filled with
// the page color so they read as punched through to the paper underneath
// (same trick PolaroidCard uses for its caption strip). Letterboxing inside
// the frame is black so the unfilled gutters look like film base, not paper.
// Edge print on the bottom strip is faded so it reads as authentic detail.
private struct Film35mmCard: View {
    let nodeId: Int

    private let frameWidth: CGFloat = 360
    private let frameHeight: CGFloat = 240
    private let stripHeight: CGFloat = 26
    private let holeWidth: CGFloat = 14
    private let holeHeight: CGFloat = 10
    private let holeCount: Int = 8

    var body: some View {
        VStack(spacing: 0) {
            sprocketStrip(showEdgePrint: false)
            SceneImage(nodeId: nodeId, contentMode: .fit)
                .frame(width: frameWidth, height: frameHeight)
                .background(Color.black)
            sprocketStrip(showEdgePrint: true)
        }
        .frame(width: frameWidth)
        .overlay(
            Rectangle()
                .strokeBorder(BookPalette.ink.opacity(0.25), lineWidth: 0.5)
        )
        .shadow(color: .black.opacity(0.20), radius: 9, x: 1, y: 4)
        .rotationEffect(.degrees(jankTilt(for: nodeId) * 0.45))
        .scaleEffect(jankScale(for: nodeId))
    }

    @ViewBuilder
    private func sprocketStrip(showEdgePrint: Bool) -> some View {
        ZStack(alignment: .bottomTrailing) {
            Color.black

            HStack(spacing: holeSpacing) {
                ForEach(0..<holeCount, id: \.self) { _ in
                    RoundedRectangle(cornerRadius: 2)
                        .fill(BookPalette.paper)
                        .frame(width: holeWidth, height: holeHeight)
                }
            }
            .padding(.horizontal, holeSpacing)

            if showEdgePrint {
                Text(edgePrint)
                    .font(.system(size: 6, weight: .regular, design: .monospaced))
                    .tracking(1)
                    .foregroundColor(Color.white.opacity(0.32))
                    .padding(.trailing, 10)
                    .padding(.bottom, 2)
            }
        }
        .frame(height: stripHeight)
    }

    private var holeSpacing: CGFloat {
        let totalHoleWidth = CGFloat(holeCount) * holeWidth
        return (frameWidth - totalHoleWidth) / CGFloat(holeCount + 1)
    }

    private var edgePrint: String {
        let n = String(format: "%02d", nodeId)
        return "KODAK 5247  ›  \(n)A  ›  \(n)"
    }
}

// MARK: - Postcard Treatment
// Landscape card: aged cream paper, panoramic image across the top,
// uppercased place-name caption below, round postmark in the upper-right
// corner. Panoramic aspect means the full illustration shows without
// cropping, which is why travel-adjacent nodes get this treatment.
private struct PostcardCard: View {
    let nodeId: Int
    let caption: String

    private let cardWidth: CGFloat = 420
    private let imageHeight: CGFloat = 200
    private let captionHeight: CGFloat = 56

    var body: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .topTrailing) {
                SceneImage(nodeId: nodeId, contentMode: .fill)
                    .frame(width: cardWidth - 24, height: imageHeight)
                    .clipped()
                    .overlay(
                        Rectangle()
                            .strokeBorder(BookPalette.ink.opacity(0.12), lineWidth: 0.5)
                    )

                Postmark()
                    .padding(10)
            }

            Text(caption.uppercased())
                .font(.system(size: 15, weight: .semibold, design: .serif))
                .tracking(2.5)
                .foregroundColor(BookPalette.inkSoft)
                .frame(width: cardWidth - 24, height: captionHeight)
        }
        .padding(12)
        .background(Color(red: 0.98, green: 0.95, blue: 0.87))
        .overlay(
            Rectangle()
                .strokeBorder(BookPalette.ink.opacity(0.18), lineWidth: 0.5)
        )
        .shadow(color: .black.opacity(0.20), radius: 8, x: 2, y: 5)
        .rotationEffect(.degrees(jankTilt(for: nodeId) * 0.4))
        .scaleEffect(jankScale(for: nodeId))
    }
}

// MARK: - Postmark
// Round rubber-stamp graphic for the postcard treatment. Deliberately
// faded so it reads as "stamped on" rather than "drawn as decoration."
private struct Postmark: View {
    var body: some View {
        let inkColor = Color(red: 0.50, green: 0.22, blue: 0.20).opacity(0.55)
        ZStack {
            Circle()
                .strokeBorder(inkColor, lineWidth: 1)
                .frame(width: 44, height: 44)
            VStack(spacing: 1) {
                Text("POSTED")
                    .font(.system(size: 5, weight: .bold, design: .serif))
                    .tracking(1.2)
                Rectangle()
                    .fill(inkColor)
                    .frame(width: 24, height: 0.6)
                Text("2024")
                    .font(.system(size: 6, weight: .bold, design: .serif))
                    .tracking(0.5)
            }
            .foregroundColor(inkColor)
        }
        .rotationEffect(.degrees(-12))
    }
}

// MARK: - Formal Treatment
// Dark wooden-style frame + cream matte. Panorama fits inside the matte
// window without cropping. No tilt — formal should feel still and composed
// against the rest of the book. Engraved-plaque caption below the frame.
private struct FormalFrame: View {
    let nodeId: Int
    let caption: String

    private let frameWidth: CGFloat = 440
    private let frameHeight: CGFloat = 320
    private let frameBorder: CGFloat = 16
    private let matteInset: CGFloat = 24

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                // outer dark frame
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.32, green: 0.22, blue: 0.13),
                                Color(red: 0.18, green: 0.11, blue: 0.06),
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        Rectangle()
                            .strokeBorder(Color.black.opacity(0.45), lineWidth: 1)
                    )

                // cream matte
                Rectangle()
                    .fill(Color(red: 0.97, green: 0.94, blue: 0.87))
                    .padding(frameBorder)
                    .overlay(
                        Rectangle()
                            .strokeBorder(BookPalette.ink.opacity(0.12), lineWidth: 0.5)
                            .padding(frameBorder)
                    )

                // illustration inside matte window
                SceneImage(nodeId: nodeId, contentMode: .fit)
                    .padding(frameBorder + matteInset)
                    .overlay(
                        Rectangle()
                            .strokeBorder(BookPalette.ink.opacity(0.35), lineWidth: 0.5)
                            .padding(frameBorder + matteInset)
                    )
            }
            .frame(width: frameWidth, height: frameHeight)
            .shadow(color: .black.opacity(0.30), radius: 10, x: 2, y: 6)

            // engraved plaque caption
            Text(caption)
                .font(.system(size: 11, weight: .regular, design: .serif))
                .italic()
                .tracking(1.5)
                .foregroundColor(BookPalette.inkMuted)
        }
    }
}

// MARK: - Running Head
// Tiny tracked small-caps label in the outer corner of the verso page.
// Per design decision: verso only (book title), nothing on recto — the
// chapter title is already prominent on the right page, so doubling it
// would be noise.
private struct RunningHead: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 9, weight: .regular, design: .serif))
            .tracking(4)
            .foregroundColor(BookPalette.inkMuted.opacity(0.7))
    }
}

// MARK: - Node Annotations
// Per-node configuration for the right page. Fill in as you author each
// node:
//
//   • rewrittenProse          — optional override for node.prose. Use this
//                               when you need to inject an anchor phrase
//                               (e.g. adding "Those were the early days."
//                               so an UnderlineReveal can hook to "early
//                               days"). Leave nil to use the prose from
//                               StoryModel.swift untouched.
//
//   • anchors                 — list of (fragmentId, phrase) pairs. Each
//                               phrase gets underlined in the prose; tap
//                               expands the .fragment body inline beneath
//                               the paragraph. Anchors only apply to
//                               .fragment-typed items (not .thought or
//                               .photo).
//
//   • marginNotePlacement     — .gutter (default) puts MarginNotes in the
//                               right-page gutter beside the prose;
//                               .nearPhoto stacks them above the polaroid
//                               row, full width. Use .nearPhoto on spreads
//                               where the photo is the focal moment and
//                               the note belongs with it.
//
// Fragments without entries here still render — .thought and .photo via
// MarginNote and PolaroidTuck respectively; unanchored .fragment items
// fall back to exposed-text reveals beneath the prose so no body text is
// lost while you wire the anchors. Empty slots render placeholder cards
// so the page structure is visible on every spread.

private enum MarginNotePlacement {
    case gutter
    case nearPhoto
}

private struct NodeAnnotation {
    var rewrittenProse: String? = nil
    var anchors: [(fragmentId: String, phrase: String)] = []
    var marginNotePlacement: MarginNotePlacement = .gutter

    // Q&A-pair-style sections that, on tap, expand to a photo + caption
    // pulled from a .photo fragment. The fragment is excluded from the
    // polaroid row at the bottom of the page (the photo lives in the
    // reveal instead).
    var photoReveals: [(question: String, fragmentId: String)] = []
}

private let nodeAnnotations: [Int: NodeAnnotation] = [
    0: NodeAnnotation(),
    1: NodeAnnotation(
        rewrittenProse: "They lived in the same house. Her ex was the roommate. They texted each other from the same room — phones hidden, smiling at their screens like teenagers. As if nobody could see. It was dumb and obvious and neither of them cared. Those were the early days.",
        anchors: [(fragmentId: "house_familyguy", phrase: "early days")]
    ),
    7: NodeAnnotation(
        anchors: [(fragmentId: "gazebo_receipt", phrase: "He planned it carefully.")]
    ),
]

private func annotation(for nodeId: Int) -> NodeAnnotation {
    nodeAnnotations[nodeId] ?? NodeAnnotation()
}

// MARK: - Right Page (text)

private struct RightPage: View {
    let node: StoryNode

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                Text(node.narratorTag)
                    .font(.system(size: 10, weight: .regular, design: .serif))
                    .tracking(4)
                    .foregroundColor(BookPalette.inkMuted)

                Text(node.title)
                    .font(.system(size: 30, weight: .semibold, design: .serif))
                    .foregroundColor(BookPalette.ink)

                AnnotatedBody(node: node)

                Spacer(minLength: 32)
            }
            .padding(.leading, 44)   // inner gutter toward the spine
            .padding(.trailing, 52)  // outer margin
            .padding(.top, 64)
            .padding(.bottom, 48)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .scrollIndicators(.hidden)
    }
}

// MARK: - Annotated Body
// The right-page content for every spread. Three annotation primitives
// pulled from the fragment data per brief §6:
//   .thought    → MarginNote      (handwriting, gutter or near-photo)
//   .photo      → PolaroidTuck    (framed card → DiscoveryPopup on tap)
//   .fragment   → UnderlineReveal (anchored phrase in prose → inline expand)
//
// Per-node configuration lives in `nodeAnnotations` at the top of this
// file. Slots without content render as placeholder cards so the page
// structure is visible during authoring.

private struct AnnotatedBody: View {
    let node: StoryNode
    @EnvironmentObject var discovery: DiscoveryState
    @State private var expandedFragmentId: String? = nil

    var body: some View {
        let all       = Fragments.forNode(node.id)
        let thoughts  = all.filter { $0.type == .thought }
        let photos    = all.filter { $0.type == .photo }
        let fragments = all.filter { $0.type == .fragment }
        let config    = annotation(for: node.id)
        let anchored  = Set(config.anchors.map { $0.fragmentId })
        let unanchored = fragments.filter { !anchored.contains($0.id) }
        let revealedPhotoIds = Set(config.photoReveals.map { $0.fragmentId })
        let polaroidPhotos = photos.filter { !revealedPhotoIds.contains($0.id) }

        return VStack(alignment: .leading, spacing: 22) {
            HStack(alignment: .top, spacing: 14) {
                proseColumn(config: config)
                    .frame(maxWidth: .infinity, alignment: .leading)

                if config.marginNotePlacement == .gutter {
                    marginNoteColumn(thoughts: thoughts)
                        .frame(width: 120, alignment: .leading)
                        .padding(.top, 6)
                }
            }
            .padding(.top, 4)

            // Combined Q&A-style sections: existing choices, photo-reveal
            // sections, and unanchored .fragment fallbacks all share the
            // same italic-underlined tap-to-reveal styling. Order:
            // node.choices → photoReveals → unanchored fragments.
            let hasSections = !node.choices.isEmpty
                || !config.photoReveals.isEmpty
                || !unanchored.isEmpty
            if hasSections {
                VStack(alignment: .leading, spacing: 18) {
                    ForEach(Array(node.choices.enumerated()), id: \.offset) { _, choice in
                        QAPair(question: choice.text, answer: choice.response)
                    }
                    ForEach(Array(config.photoReveals.enumerated()), id: \.offset) { _, entry in
                        if let frag = Fragments.find(entry.fragmentId) {
                            PhotoRevealPair(question: entry.question, fragment: frag)
                        }
                    }
                    ForEach(unanchored) { fragment in
                        QAPair(question: fragment.title, answer: fragment.body)
                    }
                }
                .padding(.top, 8)
            }

            if config.marginNotePlacement == .nearPhoto {
                marginNoteColumn(thoughts: thoughts)
                    .frame(maxWidth: 360, alignment: .leading)
                    .padding(.top, 16)
            }

            photoRow(photos: polaroidPhotos)
                .padding(.top, 16)
        }
    }

    // Prose with underlined anchor phrases and the inline expansion area
    // for whichever anchor is currently revealed.
    @ViewBuilder
    private func proseColumn(config: NodeAnnotation) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(buildAnchoredProse(config: config))
                .font(.system(size: 16, weight: .regular, design: .serif))
                .foregroundColor(BookPalette.inkSoft)
                .lineSpacing(8)
                .environment(\.openURL, OpenURLAction { url in
                    if url.scheme == "fragment" {
                        let id = url.host ?? ""
                        withAnimation(.easeOut(duration: 0.25)) {
                            expandedFragmentId = (expandedFragmentId == id) ? nil : id
                        }
                        return .handled
                    }
                    return .systemAction
                })

            if let id = expandedFragmentId, let frag = Fragments.find(id) {
                Text(frag.body)
                    .font(.system(size: 14, weight: .regular, design: .serif))
                    .italic()
                    .foregroundColor(BookPalette.ink.opacity(0.85))
                    .lineSpacing(6)
                    .padding(.leading, 14)
                    .padding(.vertical, 8)
                    .overlay(alignment: .leading) {
                        Rectangle()
                            .fill(BookPalette.accent.opacity(0.45))
                            .frame(width: 1.5)
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    // One MarginNote per .thought, stacked. Empty list → single placeholder.
    @ViewBuilder
    private func marginNoteColumn(thoughts: [MemoryFragment]) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            if thoughts.isEmpty {
                MarginNote(text: "[ margin note ]", isPlaceholder: true)
            } else {
                ForEach(thoughts) { thought in
                    MarginNote(text: thought.body)
                }
            }
        }
    }

    // One PolaroidTuck per .photo, in a row at the bottom-right. Empty
    // list → single placeholder polaroid.
    @ViewBuilder
    private func photoRow(photos: [MemoryFragment]) -> some View {
        HStack(alignment: .top, spacing: 16) {
            Spacer()
            if photos.isEmpty {
                PolaroidTuck(fragment: nil) { /* placeholder, no tap */ }
            } else {
                ForEach(photos) { photo in
                    PolaroidTuck(fragment: photo) {
                        discovery.discover(photo)
                    }
                }
            }
        }
    }

    private func buildAnchoredProse(config: NodeAnnotation) -> AttributedString {
        let baseProse = config.rewrittenProse ?? node.prose
        var attr = AttributedString(baseProse)
        for entry in config.anchors {
            if let range = attr.range(of: entry.phrase) {
                attr[range].underlineStyle = .single
                attr[range].foregroundColor = BookPalette.accent
                attr[range].link = URL(string: "fragment://\(entry.fragmentId)")
            }
        }
        return attr
    }
}

// MARK: - MarginNote
// Joshua's "god voice in the comments" — handwriting-leaning typography
// (system rounded italic for now; real handwriting font is a future asset
// choice). Placeholder mode renders muted with a dashed left rule for
// "this slot needs content" signaling during authoring.

private struct MarginNote: View {
    let text: String
    var isPlaceholder: Bool = false

    var body: some View {
        Text(text)
            .font(.system(size: 11, weight: .regular, design: .rounded))
            .italic()
            .foregroundColor(isPlaceholder
                ? BookPalette.inkMuted.opacity(0.45)
                : BookPalette.accent.opacity(0.85))
            .lineSpacing(3)
            .multilineTextAlignment(.leading)
            .padding(.leading, 8)
            .overlay(alignment: .leading) {
                if isPlaceholder {
                    Rectangle()
                        .stroke(style: StrokeStyle(lineWidth: 1, dash: [2, 2]))
                        .foregroundColor(BookPalette.inkMuted.opacity(0.35))
                        .frame(width: 1)
                } else {
                    Rectangle()
                        .fill(BookPalette.accent.opacity(0.45))
                        .frame(width: 1)
                }
            }
    }
}

// MARK: - PolaroidTuck
// Small tucked-in polaroid card. Tap lifts to the existing DiscoveryPopup
// for full-size viewing. Passing nil renders an empty placeholder polaroid
// for nodes where the photo slot hasn't been filled in yet.

private struct PolaroidTuck: View {
    let fragment: MemoryFragment?
    let onTap: () -> Void

    var body: some View {
        Button(action: { if fragment != nil { onTap() } }) {
            VStack(spacing: 8) {
                photoArea
                    .frame(width: 140, height: 100)
                    .clipped()

                Text(fragment?.title ?? " ")
                    .font(.system(size: 10, weight: .regular, design: .serif))
                    .italic()
                    .foregroundColor(fragment == nil
                        ? BookPalette.inkMuted.opacity(0.4)
                        : BookPalette.inkMuted)
                    .padding(.bottom, 4)
            }
            .padding(.horizontal, 8)
            .padding(.top, 8)
            .background(Color.white.opacity(fragment == nil ? 0.6 : 0.94))
            .overlay(
                Rectangle()
                    .stroke(BookPalette.inkMuted.opacity(0.20), lineWidth: 0.5)
            )
            .shadow(color: .black.opacity(fragment == nil ? 0.08 : 0.20),
                    radius: 4, x: 1, y: 2)
            .rotationEffect(.degrees(-2.5))
        }
        .buttonStyle(.plain)
        .disabled(fragment == nil)
    }

    @ViewBuilder
    private var photoArea: some View {
        if let name = fragment?.imageName {
            Image(name)
                .resizable()
                .scaledToFill()
        } else {
            Rectangle()
                .fill(BookPalette.paperDeep.opacity(0.55))
                .overlay(
                    Text(fragment == nil ? "[ photo slot ]" : "[ photo ]")
                        .font(.system(size: 9, weight: .light, design: .serif))
                        .foregroundColor(BookPalette.inkMuted.opacity(0.45))
                )
        }
    }
}

// MARK: - Q&A Pair
// Question is shown by default; tapping it reveals the answer beneath.
// One-way reveal — once shown, it stays shown for the rest of the session.

private struct QAPair: View {
    let question: String
    let answer: String

    @State private var revealed: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button(action: reveal) {
                Text(question)
                    .font(.system(size: 14, weight: .regular, design: .serif))
                    .italic()
                    .foregroundColor(BookPalette.inkMuted)
                    .underline(!revealed, color: BookPalette.inkMuted.opacity(0.4))
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .disabled(revealed)

            if revealed {
                Text(answer)
                    .font(.system(size: 15, weight: .regular, design: .serif))
                    .foregroundColor(BookPalette.ink.opacity(0.92))
                    .lineSpacing(7)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    private func reveal() {
        withAnimation(.easeOut(duration: 0.35)) {
            revealed = true
        }
    }
}

// MARK: - Photo Reveal Pair
// Q&A-pair-style section that, on tap, expands to a framed photo plus
// the fragment's body text as caption. Driven by entries in
// `NodeAnnotation.photoReveals`. The bound .photo fragment is excluded
// from the bottom polaroid row so the photo only lives in the reveal.

private struct PhotoRevealPair: View {
    let question: String
    let fragment: MemoryFragment

    @State private var revealed: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Button(action: reveal) {
                Text(question)
                    .font(.system(size: 14, weight: .regular, design: .serif))
                    .italic()
                    .foregroundColor(BookPalette.inkMuted)
                    .underline(!revealed, color: BookPalette.inkMuted.opacity(0.4))
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .disabled(revealed)

            if revealed {
                VStack(alignment: .leading, spacing: 12) {
                    if let imageName = fragment.imageName {
                        Image(imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 320)
                            .padding(8)
                            .padding(.bottom, 18)
                            .background(Color.white.opacity(0.88))
                            .overlay(
                                Rectangle()
                                    .stroke(BookPalette.inkMuted.opacity(0.22), lineWidth: 0.5)
                            )
                            .shadow(color: .black.opacity(0.16), radius: 3, x: 1, y: 2)
                    }

                    if !fragment.body.isEmpty {
                        Text(fragment.body)
                            .font(.system(size: 15, weight: .regular, design: .serif))
                            .foregroundColor(BookPalette.ink.opacity(0.92))
                            .lineSpacing(7)
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    private func reveal() {
        withAnimation(.easeOut(duration: 0.35)) {
            revealed = true
        }
    }
}

// MARK: - Spine Shadow
// Subtle dark gradient down the vertical center, simulating the book's binding.

private struct SpineShadow: View {
    var body: some View {
        GeometryReader { geo in
            LinearGradient(
                stops: [
                    .init(color: .black.opacity(0.00), location: 0.00),
                    .init(color: .black.opacity(0.06), location: 0.30),
                    .init(color: .black.opacity(0.22), location: 0.50),
                    .init(color: .black.opacity(0.06), location: 0.70),
                    .init(color: .black.opacity(0.00), location: 1.00),
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(width: 56, height: geo.size.height)
            .blur(radius: 4)
            .position(x: geo.size.width / 2, y: geo.size.height / 2)
        }
    }
}

// MARK: - Corner Vignettes
// Dark radial falloff in each outer corner of the book.

private struct CornerVignettes: View {
    var body: some View {
        ZStack {
            cornerGradient(center: .topLeading)
            cornerGradient(center: .topTrailing)
            cornerGradient(center: .bottomLeading)
            cornerGradient(center: .bottomTrailing)
        }
    }

    private func cornerGradient(center: UnitPoint) -> some View {
        RadialGradient(
            colors: [.black.opacity(0.00), .black.opacity(0.12)],
            center: center,
            startRadius: 220,
            endRadius: 620
        )
    }
}

// MARK: - Scene Router
// Parallel to SceneIllustration's switch, minus the HotspotOverlay.
// Scaffold only — when annotations ship they'll live on the right page,
// not as left-page hotspots (brief §6).

private struct SceneForNode: View {
    let nodeId: Int

    var body: some View {
        switch nodeId {
        case 0:  PorchSceneView(selectedChoice: nil)
        case 1:  HouseSceneView(selectedChoice: nil)
        case 2:  KitchenSceneView(selectedChoice: nil)
        case 3:  HallwaySceneView(selectedChoice: nil)
        case 4:  ShikiSceneView(selectedChoice: nil)
        case 5:  ConversationSceneView(selectedChoice: nil)
        case 6:  NeighborSceneView(selectedChoice: nil)
        case 7:  GazeboSceneView(selectedChoice: nil)
        case 8:  PierWalkSceneView(selectedChoice: nil)
        case 9:  FirstHouseSceneView(selectedChoice: nil)
        case 10: PrincessSceneView(selectedChoice: nil)
        case 11: HardChapterSceneView(selectedChoice: nil)
        case 12: MilesAndAudreySceneView(selectedChoice: nil)
        case 13: SaintPaulSceneView(selectedChoice: nil)
        case 14: InvernessSceneView(selectedChoice: nil)
        case 15: EndingSceneView(selectedChoice: nil)
        default: placeholder
        }
    }

    private var placeholder: some View {
        ZStack {
            BookPalette.paperDeep
            Text("[ illustration ]")
                .font(.system(size: 12, weight: .light, design: .serif))
                .foregroundColor(BookPalette.inkMuted.opacity(0.6))
        }
    }
}

// MARK: - Previews

#Preview("Node 0 — Porch") {
    SpreadView(node: Story.nodes[0])
        .frame(width: 1133, height: 744)
}

#Preview("Node 7 — Gazebo") {
    SpreadView(node: Story.nodes[7])
        .frame(width: 1133, height: 744)
}

#Preview("Node 15 — Ending") {
    SpreadView(node: Story.nodes[15])
        .frame(width: 1133, height: 744)
}
