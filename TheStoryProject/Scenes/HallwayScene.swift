import SwiftUI

// MARK: - Hallway Scene (Node 2)
// Uses the uploaded illustration from Assets: "HallwayScene"
struct HallwaySceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("HallwayScene")
            .resizable()
            .scaledToFit()
    }
}
