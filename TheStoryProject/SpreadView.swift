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

// MARK: - Spread View
// One spread = one node. Left page illustration, right page text.
// Designed for iPad Mini landscape (~1133×744 pts); scales up cleanly.

struct SpreadView: View {
    let node: StoryNode

    var body: some View {
        ZStack {
            BookPalette.paper
                .ignoresSafeArea()

            HStack(spacing: 0) {
                LeftPage(node: node)
                RightPage(node: node)
            }

            SpineShadow()
                .allowsHitTesting(false)

            CornerVignettes()
                .allowsHitTesting(false)
        }
        .background(BookPalette.paperDeep.ignoresSafeArea())
    }
}

// MARK: - Left Page (illustration)

private struct LeftPage: View {
    let node: StoryNode

    var body: some View {
        GeometryReader { geo in
            ZStack {
                BookPalette.paper

                SceneForNode(nodeId: node.id)
                    .frame(width: geo.size.width, height: geo.size.height)
                    .clipped()
            }
        }
    }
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

                Text(node.prose)
                    .font(.system(size: 16, weight: .regular, design: .serif))
                    .foregroundColor(BookPalette.inkSoft)
                    .lineSpacing(8)
                    .padding(.top, 4)

                if !node.choices.isEmpty {
                    VStack(alignment: .leading, spacing: 18) {
                        ForEach(Array(node.choices.enumerated()), id: \.offset) { _, choice in
                            QAPair(question: choice.text, answer: choice.response)
                        }
                    }
                    .padding(.top, 12)
                }

                // Fragment material — formerly the invisible-hotspot
                // content, now surfaced on the right page per brief §9.
                // Rendered as plain margin text for now; proper annotation
                // primitives (post-its, handwriting, polaroid frames) ship
                // in §11 step 4.
                let fragments = Fragments.forNode(node.id)
                if !fragments.isEmpty {
                    MarginsSection(fragments: fragments)
                        .padding(.top, 28)
                }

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

// MARK: - Q&A Pair
// Per brief §4: both question AND answer visible on the right page.
// No tap-to-reveal — interactivity lives in annotations (not in this scaffold).

private struct QAPair: View {
    let question: String
    let answer: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(question)
                .font(.system(size: 14, weight: .regular, design: .serif))
                .italic()
                .foregroundColor(BookPalette.inkMuted)
            Text(answer)
                .font(.system(size: 15, weight: .regular, design: .serif))
                .foregroundColor(BookPalette.ink.opacity(0.92))
                .lineSpacing(7)
        }
    }
}

// MARK: - Margins Section
// Groups all fragment material for a node under a thin divider with
// an "IN THE MARGINS" label — visible placeholder for the annotation
// system. When §11 step 4 lands, fragments get anchored to specific
// text via post-it / underline / polaroid primitives and this section
// goes away.

private struct MarginsSection: View {
    let fragments: [MemoryFragment]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 10) {
                Rectangle()
                    .fill(BookPalette.inkMuted.opacity(0.35))
                    .frame(width: 28, height: 0.5)
                Text("IN THE MARGINS")
                    .font(.system(size: 9, weight: .regular, design: .serif))
                    .tracking(3)
                    .foregroundColor(BookPalette.inkMuted.opacity(0.85))
                Rectangle()
                    .fill(BookPalette.inkMuted.opacity(0.35))
                    .frame(height: 0.5)
            }

            ForEach(fragments) { fragment in
                FragmentRow(fragment: fragment)
            }
        }
    }
}

// MARK: - Fragment Row
// One fragment rendered as titled margin text. Thoughts are italicized;
// photos show the image if one is bundled in Assets; all use a small
// type marker to differentiate.

private struct FragmentRow: View {
    let fragment: MemoryFragment

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                typeMarker
                Text(fragment.title)
                    .font(.system(size: 12, weight: .semibold, design: .serif))
                    .foregroundColor(BookPalette.inkSoft)
            }

            if let imageName = fragment.imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 180)
                    .cornerRadius(2)
                    .padding(.leading, 18)
                    .padding(.vertical, 4)
            }

            Text(fragment.body)
                .font(.system(size: 14, weight: .regular, design: .serif))
                .italic(fragment.type == .thought)
                .foregroundColor(BookPalette.ink.opacity(0.88))
                .lineSpacing(6)
                .padding(.leading, 18)
        }
    }

    @ViewBuilder
    private var typeMarker: some View {
        switch fragment.type {
        case .thought:
            Text("✎")
                .font(.system(size: 11, weight: .regular, design: .serif))
                .foregroundColor(Color(red: 0.45, green: 0.30, blue: 0.55).opacity(0.75))
        case .photo:
            Text("◱")
                .font(.system(size: 11, weight: .regular, design: .serif))
                .foregroundColor(Color(red: 0.30, green: 0.45, blue: 0.60).opacity(0.75))
        case .fragment:
            Circle()
                .fill(BookPalette.accent.opacity(0.6))
                .frame(width: 5, height: 5)
                .padding(.bottom, 2)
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
