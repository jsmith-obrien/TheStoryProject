import SwiftUI

// MARK: - Kitchen Scene (Node 3)
// Uses the uploaded illustration from Assets: "KitchenScene"
struct KitchenSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("KitchenScene")
            .resizable()
            .scaledToFit()
    }
}
