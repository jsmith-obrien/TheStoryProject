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
        }
        .frame(minWidth: 800, minHeight: 640)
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
