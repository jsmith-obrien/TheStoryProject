import SwiftUI

// MARK: - Hotspot Overlay
struct HotspotOverlay: View {
    let nodeId: Int
    let illustrationSize: CGSize
    @EnvironmentObject var discovery: DiscoveryState

    var body: some View {
        ZStack {
            ForEach(Hotspots.forNode(nodeId), id: \.id) { hotspot in
                let alreadyFound = discovery.isDiscovered(hotspot.id)
                let fragment = Fragments.find(hotspot.fragmentId)
                let color = colorFor(fragment: fragment)

                HotspotMarker(
                    radius: hotspot.radius,
                    color: color,
                    found: alreadyFound,
                    action: {
                        if let fragment = fragment {
                            discovery.discover(fragment)
                        }
                    }
                )
                .position(
                    x: illustrationSize.width * hotspot.xRatio,
                    y: illustrationSize.height * hotspot.yRatio
                )
            }
        }
        .frame(width: illustrationSize.width, height: illustrationSize.height)
    }

    func colorFor(fragment: MemoryFragment?) -> Color {
        switch fragment?.type {
        case .thought: return Color(red: 0.78, green: 0.62, blue: 1.00) // purple
        case .photo:   return Color(red: 1.00, green: 0.85, blue: 0.45) // amber
        default:       return Color.white
        }
    }
}

// MARK: - Hotspot Marker
struct HotspotMarker: View {
    let radius: Double
    let color: Color
    let found: Bool
    let action: () -> Void
    @State private var pulse = false
    @State private var hovered = false

    var body: some View {
        Button(action: action) {
            ZStack {
                // Hit target (invisible, bigger than visible dot)
                Circle()
                    .fill(Color.white.opacity(0.001))
                    .frame(width: radius * 2, height: radius * 2)

                if !found {
                    // Outer pulsing ring
                    Circle()
                        .stroke(color.opacity(hovered ? 0.9 : 0.55), lineWidth: 1.5)
                        .frame(width: pulse ? 22 : 14, height: pulse ? 22 : 14)
                        .opacity(pulse ? 0.0 : 0.8)

                    // Solid inner dot
                    Circle()
                        .fill(color.opacity(hovered ? 1.0 : 0.85))
                        .frame(width: hovered ? 11 : 9, height: hovered ? 11 : 9)
                        .shadow(color: color.opacity(0.6), radius: 4)

                    // White center pip
                    Circle()
                        .fill(Color.white.opacity(0.9))
                        .frame(width: 3, height: 3)
                } else {
                    // Discovered — faded checkmark-ish dot
                    Circle()
                        .stroke(color.opacity(0.3), lineWidth: 1)
                        .frame(width: 9, height: 9)
                    Circle()
                        .fill(color.opacity(0.25))
                        .frame(width: 5, height: 5)
                }
            }
        }
        .buttonStyle(.plain)
        .onHover { over in
            withAnimation(.easeInOut(duration: 0.15)) { hovered = over }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.6).repeatForever(autoreverses: false)) {
                pulse = true
            }
        }
    }
}

// MARK: - Discovery Popup
struct DiscoveryPopup: View {
    let fragment: MemoryFragment
    let onDismiss: () -> Void
    @State private var appeared = false

    private var bgColor: Color {
        switch fragment.type {
        case .thought:
            return Color(red: 0.06, green: 0.04, blue: 0.12)
        case .photo:
            return Color(red: 0.10, green: 0.08, blue: 0.04)
        default:
            return Color(red: 0.08, green: 0.06, blue: 0.10)
        }
    }

    private var accentColor: Color {
        switch fragment.type {
        case .thought:
            return Color(red: 0.65, green: 0.55, blue: 0.90)
        case .photo:
            return Color(red: 0.90, green: 0.78, blue: 0.45)
        default:
            return .white
        }
    }

    private var tagText: String {
        switch fragment.type {
        case .thought: return "What I Was Thinking"
        case .photo:   return "Photo"
        default:       return fragment.title
        }
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.55)
                .ignoresSafeArea()
                .onTapGesture { onDismiss() }

            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    if fragment.imageName == nil {
                        Text("— \(tagText) —")
                            .font(.system(size: 11, weight: .regular, design: .serif))
                            .tracking(3)
                            .textCase(.uppercase)
                            .foregroundColor(accentColor.opacity(0.5))
                    }
                    Spacer()
                    Button(action: onDismiss) {
                        Image(systemName: "xmark")
                            .font(.system(size: 11))
                            .foregroundColor(.white.opacity(0.3))
                    }
                    .buttonStyle(.plain)
                }

                if fragment.type == .photo {
                    // Photo style — polaroid-esque with caption
                    VStack(spacing: 12) {
                        Group {
                            if let imageName = fragment.imageName {
                                Image(imageName)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(maxWidth: 360, maxHeight: 180)
                                    .cornerRadius(4)
                            } else {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color(red: 0.15, green: 0.12, blue: 0.08))
                                    .frame(height: 120)
                                    .overlay(
                                        Text("[ \(fragment.title) ]")
                                            .font(.system(size: 11, weight: .light, design: .serif))
                                            .foregroundColor(accentColor.opacity(0.3))
                                    )
                            }
                        }
                        .padding(.horizontal, 20)

                        Text(fragment.body)
                            .font(.system(size: 14, weight: .light, design: .serif))
                            .foregroundColor(accentColor.opacity(0.85))
                            .italic()
                            .padding(.horizontal, 20)
                    }
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(red: 0.95, green: 0.92, blue: 0.85).opacity(0.06))
                    )
                } else {
                    // Thought or fragment style
                    Text(fragment.body)
                        .font(.system(size: 16, weight: .light, design: .serif))
                        .foregroundColor(.white.opacity(0.88))
                        .lineSpacing(8)
                        .italic()
                }

                Text("tap anywhere to continue")
                    .font(.system(size: 10, weight: .light, design: .serif))
                    .tracking(2)
                    .textCase(.uppercase)
                    .foregroundColor(.white.opacity(0.2))
            }
            .padding(36)
            .frame(maxWidth: 480)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(bgColor.opacity(0.97))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(accentColor.opacity(0.10), lineWidth: 1)
                    )
            )
            .scaleEffect(appeared ? 1.0 : 0.94)
            .opacity(appeared ? 1.0 : 0)
        }
        .onAppear {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) { appeared = true }
        }
    }
}
