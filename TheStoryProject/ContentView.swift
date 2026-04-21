import SwiftUI

struct ContentView: View {
    @State private var currentNodeIndex: Int = 0
    @State private var flashOpacity: Double = 0
    @StateObject private var discovery = DiscoveryState()

    var body: some View {
        ZStack {
            if discovery.show2108 {
                Ending2108View()
                    .transition(.opacity)
            } else {
                ZStack {
                    NodeView(
                        node: Story.nodes[currentNodeIndex],
                        onContinue: { advanceToNextNode() }
                    )
                    .id(currentNodeIndex)
                    .environmentObject(discovery)

                    Color.white
                        .opacity(flashOpacity)
                        .ignoresSafeArea()
                        .allowsHitTesting(false)
                }
            }

            if discovery.showingFragment, let fragment = discovery.activeFragment {
                DiscoveryPopup(fragment: fragment) {
                    discovery.dismiss()
                }
                .transition(.opacity)
                .zIndex(10)
            }

            VStack {
                Spacer()
                HStack(spacing: 16) {
                    Button("← Back") { devBack() }
                    Text(devLabel)
                        .font(.system(size: 11, weight: .medium, design: .monospaced))
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.red.opacity(0.85))
                        .cornerRadius(4)
                    Button("Forward →") { devForward() }
                }
                .padding(10)
                .background(Color.black.opacity(0.6))
                .cornerRadius(8)
                .padding(.bottom, 12)
            }
            .zIndex(100)
        }
        .frame(minWidth: 800, minHeight: 640)
    }

    var devLabel: String {
        if discovery.show2108 {
            return "REMOVE ME — 2108 (secret)"
        }
        let title = Story.nodes[currentNodeIndex].title
        return "REMOVE ME — Node \(currentNodeIndex): \(title)"
    }

    func devBack() {
        discovery.dismiss()
        if discovery.show2108 {
            discovery.show2108 = false
            return
        }
        if currentNodeIndex > 0 { currentNodeIndex -= 1 }
    }

    func devForward() {
        discovery.dismiss()
        if discovery.show2108 { return }
        if currentNodeIndex < Story.nodes.count - 1 {
            currentNodeIndex += 1
        } else {
            discovery.show2108 = true
        }
    }

    func advanceToNextNode() {
        guard currentNodeIndex < Story.nodes.count - 1 else { return }
        withAnimation(.easeIn(duration: 0.25)) { flashOpacity = 1.0 }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            currentNodeIndex += 1
            withAnimation(.easeOut(duration: 0.6)) { flashOpacity = 0 }
        }
    }
}

#Preview {
    ContentView()
        .frame(width: 900, height: 640)
}
