import SwiftUI

// MARK: - Porch Scene (Node 0)
// Uses the uploaded illustration from Assets: "PorchScene"
struct PorchSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("PorchScene")
            .resizable()
            .scaledToFit()
    }
}
