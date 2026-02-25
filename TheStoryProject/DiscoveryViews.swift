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
                Button(action: {
                    if let fragment = Fragments.find(hotspot.fragmentId), !alreadyFound {
                        discovery.discover(fragment)
                    }
                }) {
                    Circle()
                        .fill(Color.white.opacity(0.001))
                        .frame(width: hotspot.radius * 2, height: hotspot.radius * 2)
                        .overlay(
                            Circle()
                                .stroke(Color.white.opacity(alreadyFound ? 0 : 0.07), lineWidth: 1)
                        )
                }
                .buttonStyle(.plain)
                .position(
                    x: illustrationSize.width * hotspot.xRatio,
                    y: illustrationSize.height * hotspot.yRatio
                )
            }
        }
        .frame(width: illustrationSize.width, height: illustrationSize.height)
    }
}

// MARK: - Discovery Popup
struct DiscoveryPopup: View {
    let fragment: MemoryFragment
    let onDismiss: () -> Void
    @State private var appeared = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.55)
                .ignoresSafeArea()
                .onTapGesture { onDismiss() }

            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    Text("— \(fragment.title) —")
                        .font(.system(size: 11, weight: .regular, design: .serif))
                        .tracking(3)
                        .textCase(.uppercase)
                        .foregroundColor(.white.opacity(0.4))
                    Spacer()
                    Button(action: onDismiss) {
                        Image(systemName: "xmark")
                            .font(.system(size: 11))
                            .foregroundColor(.white.opacity(0.3))
                    }
                    .buttonStyle(.plain)
                }

                Text(fragment.body)
                    .font(.system(size: 16, weight: .light, design: .serif))
                    .foregroundColor(.white.opacity(0.88))
                    .lineSpacing(8)
                    .italic()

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
                    .fill(Color(red: 0.08, green: 0.06, blue: 0.10).opacity(0.97))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.08), lineWidth: 1)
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
