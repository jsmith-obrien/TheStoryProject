import SwiftUI

// MARK: - Scene Illustration Router
struct SceneIllustration: View {
    let node: StoryNode
    let selectedChoice: Int?
    @EnvironmentObject var discovery: DiscoveryState

    var body: some View {
        GeometryReader { geo in
            ZStack {
                switch node.id {
                case 0:  PorchSceneView(selectedChoice: selectedChoice)
                case 1:  HouseSceneView(selectedChoice: selectedChoice)
                case 2:  KitchenSceneView(selectedChoice: selectedChoice)
                case 3:  HallwaySceneView(selectedChoice: selectedChoice)
                case 4:  ShikiSceneView(selectedChoice: selectedChoice)
                case 5:  ConversationSceneView(selectedChoice: selectedChoice)
                case 6:  NeighborSceneView(selectedChoice: selectedChoice)
                case 7:  GazeboSceneView(selectedChoice: selectedChoice)
                case 8:  PierWalkSceneView(selectedChoice: selectedChoice)
                case 9:  FirstHouseSceneView(selectedChoice: selectedChoice)
                case 10: PrincessSceneView(selectedChoice: selectedChoice)
                case 11: HardChapterSceneView(selectedChoice: selectedChoice)
                case 12: MilesAndAudreySceneView(selectedChoice: selectedChoice)
                case 13: SaintPaulSceneView(selectedChoice: selectedChoice)
                case 14: InvernessSceneView(selectedChoice: selectedChoice)
                case 15: EndingSceneView(selectedChoice: selectedChoice)
                default: PlaceholderScene(node: node)
                }

                HotspotOverlay(nodeId: node.id, illustrationSize: geo.size)
                    .environmentObject(discovery)
            }
        }
    }
}

// MARK: - Placeholder Scene
struct PlaceholderScene: View {
    let node: StoryNode

    var body: some View {
        ZStack {
            node.theme.glowColor.opacity(0.05)
            VStack(spacing: 8) {
                Text("[ \(node.title) ]")
                    .font(.system(size: 13, weight: .light, design: .serif))
                    .tracking(2)
                    .foregroundColor(node.theme.accentColor.opacity(0.4))
                Text("Illustration coming")
                    .font(.system(size: 11, weight: .light, design: .serif))
                    .foregroundColor(node.theme.accentColor.opacity(0.2))
            }
        }
    }
}
