import SwiftUI

// MARK: - Pier Walk Scene (Node 8)
// Uses the uploaded illustration from Assets: "PierWalkScene"
struct PierWalkSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("PierWalkScene")
            .resizable()
            .scaledToFit()
    }
}
