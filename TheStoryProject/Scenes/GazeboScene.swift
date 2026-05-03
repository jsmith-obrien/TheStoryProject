import SwiftUI

// MARK: - Gazebo Scene (Node 7)
// Uses the uploaded illustration from Assets: "GazeboScene"
struct GazeboSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("GazeboScene")
            .resizable()
            .scaledToFit()
    }
}
