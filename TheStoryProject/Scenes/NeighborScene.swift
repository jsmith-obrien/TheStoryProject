import SwiftUI

// MARK: - Neighbor Scene (Node 5)
// Uses the uploaded illustration from Assets: "NeighborScene"
struct NeighborSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("NeighborScene")
            .resizable()
            .scaledToFit()
    }
}
